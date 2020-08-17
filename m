From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 15:12:57 +0000
Message-ID: <95596.rc471547575@nixpkgs.nixlore.dev>
In-Reply-To: <95596.rc471542759@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.rc471542759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471547575
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "foot";
> +  version = "1.4.4";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/foot.git";

weird… nixpkgs-review works fine for me. maybe try cloning the repo manually somewhere maybe will yield a helpful error message?!
