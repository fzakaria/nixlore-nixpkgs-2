From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:59:26 +0000
Message-ID: <101127.rc525625737@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.b7a8df78eb8e@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.b7a8df78eb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525625737
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
> @@ -21,4 +21,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ eelco dtzWill ];
>    };
> +
> +  passthru.pagerCommand = "less";

(See other comment)

Shouldn't this be `less -R`?
