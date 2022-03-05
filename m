From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wego: unstable-2019-02-11 -> 2.1
Date: Sat, 05 Mar 2022 10:27:21 +0000
Message-ID: <161340.rc820079903@nixpkgs.nixlore.dev>
In-Reply-To: <161340.rc819969458@nixpkgs.nixlore.dev>
References: <161340@nixpkgs.nixlore.dev> <161340.rc819969458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161340#discussion_r820079903
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wego/default.nix b/pkgs/applications/misc/wego/default.nix
> @@ -1,23 +1,21 @@
> [...]
> -  src = fetchgit {
> -    inherit rev;
> -    url = "https://github.com/schachmat/wego";
> -    sha256 = "1affzwi5rbp4zkirhmby8bvlhsafw7a4rs27caqwyj8g3jhczmhy";
> +  src = fetchFromGitHub {
> +    owner = "schachmat";
> +    repo = pname;
> +    rev = "${version}";

updated
