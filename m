From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.opytimark: init at 1.0.8
Date: Thu, 24 Nov 2022 16:59:52 +0000
Message-ID: <202699.rc1031711974@nixpkgs.nixlore.dev>
In-Reply-To: <202699.patch.18e8f906f317@nixpkgs.nixlore.dev>
References: <202699@nixpkgs.nixlore.dev> <202699.patch.18e8f906f317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202699#discussion_r1031711974
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opytimark/default.nix b/pkgs/development/python-modules/opytimark/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "opytimark"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Opytimark is a Python library consisting of optimization benchmarking functions";
> +    homepage = "https://github.com/gugarosa/opytimark";
> +    license = licenses.asl20;

`nix-update` will take this to generate the commit messages.

```suggestion
    changelog = "https://github.com/gugarosa/opytimark/releases/tag/v${version}";
    license = licenses.asl20;
```
