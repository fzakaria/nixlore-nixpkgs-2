From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Wed, 16 Aug 2023 17:08:12 +0000
Message-ID: <220057.rc1296205283@nixpkgs.nixlore.dev>
In-Reply-To: <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1296205283
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "mcap-cli";
> +  version = "0.0.31";
> +
> +  src = fetchgit {
> +    url = "https://github.com/foxglove/mcap";
> +    rev = "releases/mcap-cli/v${version}";
> +    sha256 = "sha256-SmI2MSKf4j6u+MnO1WH4s8i9H9kpUkjIhhrwk/qht2s=";

```suggestion
    hash = "sha256-SmI2MSKf4j6u+MnO1WH4s8i9H9kpUkjIhhrwk/qht2s=";
```

I think it should be `hash`
