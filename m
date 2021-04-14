From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Wed, 14 Apr 2021 19:46:55 +0000
Message-ID: <119452.rc613540761@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#discussion_r613540761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pkg = "erlware_commons";
> +    version = "1.4.0";
> +    sha256 = "185ECF5CF43BAB3A013DDB3614CE7BBA7F6C7A827904E64E57DA54FCDFDCE2E6";
> +  };
> +  cth_readable = fetchHex {
> +    pkg = "cth_readable";
> +    version = "1.5.0";
> +    sha256 = "BD81CDFBC9A3088621AA6AC4F20B5CEBC741D1E9C6B555F3F7D0369C9D59A87C";

Please use base64 encoded hashes.
