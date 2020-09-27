From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoint2: init at 0.2.1
Date: Sun, 27 Sep 2020 01:04:01 +0000
Message-ID: <98895.rc495512128@nixpkgs.nixlore.dev>
In-Reply-To: <98895.patch.6d59a7e4848d@nixpkgs.nixlore.dev>
References: <98895@nixpkgs.nixlore.dev> <98895.patch.6d59a7e4848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98895#discussion_r495512128
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkPhase = ''
> +    # 0.2.1 has incompatible pycache files included, but this is fixed in master
> +    rm -rf tests/__pycache__
> +    pytest tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "easy to use command-line interface for python modules";

```suggestion
    description = "Easy to use command-line interface for python modules";
```
