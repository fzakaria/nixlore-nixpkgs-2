From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: fix theme dependency resolution in systemd stage 1
Date: Thu, 11 Aug 2022 02:32:37 +0000
Message-ID: <179619.r1069120256@nixpkgs.nixlore.dev>
In-Reply-To: <179619@nixpkgs.nixlore.dev>
References: <179619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179619#pullrequestreview-1069120256
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on `nixos-22.05`. It fixes an issue (https://github.com/NixOS/nixpkgs/issues/26722) where the graphical password prompt is not shown for the default `bgrt` theme.
