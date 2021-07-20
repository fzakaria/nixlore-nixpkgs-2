From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade pudb
Date: Tue, 20 Jul 2021 20:36:36 +0000
Message-ID: <130842.rc673474295@nixpkgs.nixlore.dev>
In-Reply-To: <130842.patch.986a16c6c077@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev> <130842.patch.986a16c6c077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842#discussion_r673474295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
> @@ -3,27 +3,30 @@
> [...]
>    doCheck = !isPy3k;
>  
> +  pythonImportsCheck = [ "pudb" ];
> +
>    meta = with lib; {
>      description = "A full-screen, console-based Python debugger";
>      license = licenses.mit;
>      platforms = platforms.all;

You want to add yourself as a maintainer?

```suggestion
```
defaults to the platforms of python.
