From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.safe-pysha3: init at 1.0.3
Date: Sun, 29 Jan 2023 20:45:26 +0000
Message-ID: <213427.rc1090048891@nixpkgs.nixlore.dev>
In-Reply-To: <213427.patch.7a0b9d667de3@nixpkgs.nixlore.dev>
References: <213427@nixpkgs.nixlore.dev> <213427.patch.7a0b9d667de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213427#discussion_r1090048891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Kd+lb9t5ney50BvdfbwPKAb0Ro0sKW+DtuN9hlMZF8I=";
> +  };
> +
> +  meta = {
> +    description = "SHA-3 (Keccak) for Python 3.9 - 3.11";

```suggestion
    changelog = "https://github.com/5afe/pysha3/releases/tag/v${version}";
    description = "SHA-3 (Keccak) for Python 3.9 - 3.11";
```

Add the changelog pattern.
