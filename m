From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Mon, 31 Jul 2023 16:50:29 +0000
Message-ID: <239198.c1658762014@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-1658762014
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement the recommendations today, but failed at a specific line, [`lndir ${gitea.data}/ $out/`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitea/default.nix#L74).

In Nextcloud I edit a function that generalizes over the different versions (nextcloud 25, 26, 27). How can I reference the output of the correct version? (Using `services.nextcloud.package` is not possible, as package building _should_ be service config independent, correct?)
