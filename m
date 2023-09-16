From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sat, 16 Sep 2023 00:22:13 +0000
Message-ID: <255080.rc1327874940@nixpkgs.nixlore.dev>
In-Reply-To: <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1327874940
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "manuf";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "coolbho3k";
> +    repo = "manuf";
> +    rev = "${version}";
> +    sha256 = "sha256-3CFs3aqwE8rZPwU1QBqAGxNHT5jg7ymG12yBD56gTNI=";

```suggestion
    hash = "sha256-3CFs3aqwE8rZPwU1QBqAGxNHT5jg7ymG12yBD56gTNI=";
```
