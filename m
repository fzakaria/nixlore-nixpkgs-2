From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Wed, 23 Mar 2022 22:26:24 +0000
Message-ID: <165183.rc833771464@nixpkgs.nixlore.dev>
In-Reply-To: <165183.rc832828500@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev> <165183.rc832828500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#discussion_r833771464
X-GitHub-Login: mausch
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

Done in https://github.com/NixOS/nixpkgs/pull/165183/commits/bc4bf3e4b6d33a1997f44b6a4f495717256eec6d
