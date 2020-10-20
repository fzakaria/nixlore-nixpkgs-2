From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: 1.8.19 -> 1.8.20
Date: Tue, 20 Oct 2020 19:01:57 +0000
Message-ID: <100881.rc508769961@nixpkgs.nixlore.dev>
In-Reply-To: <100881.patch.9b0a9d878518@nixpkgs.nixlore.dev>
References: <100881@nixpkgs.nixlore.dev> <100881.patch.9b0a9d878518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100881#discussion_r508769961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchurl {
>      urls = [
>        "mirror://sourceforge/doxygen/${name}.src.tar.gz" # faster, with https, etc.
>        "http://doxygen.nl/files/${name}.src.tar.gz"
>      ];
> -    sha256 = "1lvqfw2yzba588c5ggl8yhw7aw4xkk44mrghsd9yqlajc48x25dc";
> +    sha256 = "sha256-4NtpeShv18zTqZr5+XOX8rrlBTLk7LMSqhiGL4QB3ew=";

I recall it was said it needs to be without the `sha256-`. Works both ways thoughs.
