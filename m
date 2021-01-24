From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: fix
Date: Sun, 24 Jan 2021 01:11:13 +0000
Message-ID: <109940.rc563220686@nixpkgs.nixlore.dev>
In-Reply-To: <109940.patch.45a2edbe4a9d@nixpkgs.nixlore.dev>
References: <109940@nixpkgs.nixlore.dev> <109940.patch.45a2edbe4a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109940#discussion_r563220686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  disabledTests = [
> +    # depends on doit-py, which has a circular dependency on doit
> +    "test___main__.py"
> +  ];
> +
> +  disabled = !isPy3k;
> +

```suggestion
```
