From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Thu, 06 Aug 2020 09:48:14 +0000
Message-ID: <94444.c669830110@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-669830110
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan as @vcunat already pointed out this is most certainly due to your `mesa` override. You can drop it (including `environment.variables.MESA_LOADER_DRIVER_OVERRIDE`) on `nixos-unstable` as it's already the default. I've updated the Wiki page (https://nixos.wiki/wiki/Intel_Graphics - thanks for linking it in your comment).
