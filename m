From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add a package for ble.sh
Date: Sun, 03 Apr 2022 09:41:50 +0000
Message-ID: <160857.rc841195085@nixpkgs.nixlore.dev>
In-Reply-To: <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev> <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857#discussion_r841195085
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.3.3"; 
> +
> +  src = fetchgit {
> +    url = "https://github.com/akinomyoga/ble.sh.git";
> +    rev = "398e404d624ef6365d9175882e24f6e180d8b6b2";
> +    sha256 = "09i6a45lcd8gb0397hcffwsc5fqam8f7wk2yw9qgjjrb7i9n1235";
> +  };
> +  configurePhase = ''

Should the dependency on `gawk` be explicit?, i.e. `buildInputs = [ gawk ];`.
