From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rml: init at 1.09.07
Date: Fri, 11 Nov 2022 07:18:29 +0000
Message-ID: <200458.rc1019913864@nixpkgs.nixlore.dev>
In-Reply-To: <200458.rc1019703856@nixpkgs.nixlore.dev>
References: <200458@nixpkgs.nixlore.dev> <200458.rc1019703856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200458#discussion_r1019913864
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rml/default.nix b/pkgs/development/compilers/rml/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "rml";
> +  version = "1.09.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "reactiveml";
> +    repo = pname;
> +    rev = "${pname}-${version}-2021-07-26";
> +    sha256 = "sha256-UFqXQBeIQMSV4O439j9s06p1hh7xA98Tu79FsjK9PIY=";

Done. Also NixOS/rfcs#131.
