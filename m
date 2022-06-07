From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Tue, 07 Jun 2022 21:43:55 +0000
Message-ID: <173452.rc891734359@nixpkgs.nixlore.dev>
In-Reply-To: <173452.rc889479146@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.rc889479146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r891734359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nbb";
> +  version = "0.5.103";
> +
> +  src = fetchFromGitHub {
> +    owner = "babashka";
> +    repo = pname;
> +    rev = "release_v${version}";

The tag is wrong. You must correct the tag otherwise the package will not start to build by ofborg which is required for a merge.
