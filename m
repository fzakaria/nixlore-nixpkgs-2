From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 21 Aug 2022 01:29:40 +0000
Message-ID: <187032.rc950769018@nixpkgs.nixlore.dev>
In-Reply-To: <187032.patch.5f0eee0e79eb@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.patch.5f0eee0e79eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r950769018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +   ];
> +  disabledTestPaths = [
> +    # touches network
> +    "test/test_tunneling.py"
> +    "test/test_external.py"
> +  ];
> +  disabledTests = [
> +    # touches network

```suggestion
    # requires network connection
```
because local networking would work in tests
