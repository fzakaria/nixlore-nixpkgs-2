From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changie: init at 1.8.0
Date: Sat, 27 Aug 2022 07:44:07 +0000
Message-ID: <188417.rc956552024@nixpkgs.nixlore.dev>
In-Reply-To: <188417.patch.eb875f9530cf@nixpkgs.nixlore.dev>
References: <188417@nixpkgs.nixlore.dev> <188417.patch.eb875f9530cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188417#discussion_r956552024
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/changie/default.nix b/pkgs/development/tools/changie/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "sha256-+Q0vNMd8wFz+9bOPfqdPpN2brnUmIf46/9rUYsCTUrQ=";
> +
> +  meta = with lib; {
> +    homepage = "https://changie.dev";
> +    description = "Automated changelog tool for preparing releases with lots of customization options";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ ];

Maintainer is needed, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
