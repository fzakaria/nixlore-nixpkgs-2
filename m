From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Fri, 23 Jul 2021 07:23:12 +0000
Message-ID: <131103.rc675356386@nixpkgs.nixlore.dev>
In-Reply-To: <131103.rc675109869@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.rc675109869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r675356386
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "Orange-OpenSource";
> +    repo = "hurl";
> +    rev = version;
> +    sha256 = "0hbyqj794pvvfrg6jgz63mih73bnmnvgmwbv705c2238w7wsgk9w";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

@fabaff not sure to get what you say. It's first time I'm packaging a rust application.

Looking at `buildRustPackage` it requires either cargoSha256, cargoHash, cargoVendorDir, or cargoLock, and `cargoLock` uses a local file not some that can be found in the source as I can tell
