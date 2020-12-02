From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Wed, 02 Dec 2020 12:38:39 +0000
Message-ID: <104494.rc534134963@nixpkgs.nixlore.dev>
In-Reply-To: <104494.rc534128899@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev> <104494.rc534128899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#discussion_r534134963
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -1,16 +1,32 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner  = "alecthomas";
> -    repo   = "chroma";
> +  src = fetchgit {
> +    url    = "https://github.com/alecthomas/chroma.git";
>      rev    = "v${version}";
> -    sha256 = "1gwwfn26aipzzvyy466gi6r54ypfy3ylnbi8c4xwch9pkgw16w98";
> +    sha256 = "05dwp8l6wfyzxc84q4a4xydabx7x9k63x3mv7d8sjvcx6wzkp1i6";

Whoops.
