From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 21:58:30 +0000
Message-ID: <137438.rc721745818@nixpkgs.nixlore.dev>
In-Reply-To: <137438.rc721730129@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.rc721730129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721745818
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-facebook.nix b/nixos/modules/services/misc/mautrix-facebook.nix
> @@ -0,0 +1,195 @@
> [...]
> +          };
> +
> +          appservice = rec {
> +            address = "http://${hostname}:${toString port}";
> +            hostname = "localhost";
> +            port = 29319;
> +
> +            database = "postgresql://";

I don't see much value to this. They still have to configure this so null vs postgres with default settings doesn't seem too much different.
