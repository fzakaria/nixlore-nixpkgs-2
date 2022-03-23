From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Wed, 23 Mar 2022 04:05:01 +0000
Message-ID: <165183.rc832828500@nixpkgs.nixlore.dev>
In-Reply-To: <165183.patch.d7e9eb35e20e@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev> <165183.patch.d7e9eb35e20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#discussion_r832828500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/osm-search/Nominatim.git";
> +    rev = "v${version}";
> +    sha256 = "sha256-sKI/KBKveb5kAWJ7y1xw+ZF1thynr402rJhVjkIdFMo=";
> +  };
> +
> +  buildInputs = [
> +    cmake

this goes into nativeBuildInputs with all other binaries that are executed at build time.
