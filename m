From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Tue, 18 Jul 2023 11:38:44 +0000
Message-ID: <234582.rc1266646331@nixpkgs.nixlore.dev>
In-Reply-To: <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1266646331
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-XS71oIydyLYtx6OQGO5NrhjVSyZxnhufrZ1y/6TffPo=";
> +  };
> +
> +  disabled = pythonOlder "3.9";
> +
> +  propagatedBuildInputs = [

```suggestion
  nativeBuildInputs = [
    setuptools
  ];

  propagatedBuildInputs = [
```
