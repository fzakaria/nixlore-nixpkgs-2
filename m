From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:32:28 +0000
Message-ID: <260240.rc1374669607@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371673420@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371673420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374669607
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ]
> +}:
> +
> +symlinkJoin rec {
> +  pname = "wordlists";
> +  version = "unstable-2023-10-10";
> +
> +  name = "${pname}-${version}";

this doesn't work for `symlinkJoin` sadly
