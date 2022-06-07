From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goresym: init at 1.2
Date: Tue, 07 Jun 2022 12:09:44 +0000
Message-ID: <175960.rc891137433@nixpkgs.nixlore.dev>
In-Reply-To: <175960.rc889493102@nixpkgs.nixlore.dev>
References: <175960@nixpkgs.nixlore.dev> <175960.rc889493102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175960#discussion_r891137433
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goresym/default.nix b/pkgs/development/tools/goresym/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  vendorSha256 = "sha256-dnQ/tP4RS6WkACobfW7jTTJSHbLrdlZDy1fmO65743Q=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Go symbol recovery tool ";

Fixed.
