From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.complycube: init at 1.1.6
Date: Sat, 28 Oct 2023 03:18:25 +0000
Message-ID: <236895.rc1375155907@nixpkgs.nixlore.dev>
In-Reply-To: <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
References: <236895@nixpkgs.nixlore.dev> <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236895#discussion_r1375155907
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pyhumps
> +    requests
> +    setuptools

```suggestion
```
setuptools should go to nativeBuildInputs.
