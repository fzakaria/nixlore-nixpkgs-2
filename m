From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:28:40 +0000
Message-ID: <260240.rc1374664623@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371830089@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371830089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374664623
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    seclists
> +    wfuzz
> +  ]
> +}:
> +
> +symlinkJoin rec {
> +  pname = "wordlists";
> +  version = "unstable-2023-10-10";

I don't know, I just went with the version scheme I know which is either use the upstream version which we don't have here or use unstable-date-of-last-edit 

Feel free to make suggestions on how we should version it.
