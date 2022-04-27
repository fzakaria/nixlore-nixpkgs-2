From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 0.3.0 -> 0.4.0
Date: Wed, 27 Apr 2022 15:12:33 +0000
Message-ID: <170639.rc859923977@nixpkgs.nixlore.dev>
In-Reply-To: <170639.patch.0094e13d4783@nixpkgs.nixlore.dev>
References: <170639@nixpkgs.nixlore.dev> <170639.patch.0094e13d4783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170639#discussion_r859923977
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fulcio/default.nix b/pkgs/tools/security/fulcio/default.nix
> @@ -55,19 +58,26 @@ buildGoModule rec {
> [...]
> +      Fulcio was designed to run as a centralized, public-good instance backed
> +      up by other transparency logs. Development is now underway to support
> +      different delegation models, and to deploy and run Fulcio as a
> +      disconnected instance.
> +    '';
>      license = licenses.asl20;
>      maintainers = with maintainers; [ lesuisse jk ];
> -    mainProgram = "fulcio-server";

No replacement?
