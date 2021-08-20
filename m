From: "edlimerkaj" <edlimerkaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dyff: init at 1.4.3
Date: Fri, 20 Aug 2021 09:03:23 +0000
Message-ID: <134772.rc692790294@nixpkgs.nixlore.dev>
In-Reply-To: <134772.rc692353856@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev> <134772.rc692353856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772#discussion_r692790294
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  version = "1.4.3";
> +in
> +
> +buildGoModule rec {
> +  inherit version;
> +
> +  pname = "dyff";

Thank you for your feedback. I have made the suggested changes.
