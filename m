From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quickder: 1.3.0 -> 1.7.1
Date: Mon, 01 Aug 2022 21:16:18 +0000
Message-ID: <184588.rc934926371@nixpkgs.nixlore.dev>
In-Reply-To: <184588.patch.43fe1cb0dcf6@nixpkgs.nixlore.dev>
References: <184588@nixpkgs.nixlore.dev> <184588.patch.43fe1cb0dcf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184588#discussion_r934926371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickmem/default.nix b/pkgs/development/libraries/quickmem/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Memory pooling for ARPA2 projects";
> +    homepage = "https://gitlab.com/arpa2/Quick-MEM/";
> +    license = licenses.bsd2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

This is not allowed. maintainers must be set presumable to yourself.
