From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_replace_`lib/${python.libPrefix}/site?= =?utf-8?q?-packages`_with_its_sh=E2=80=A6?=
Date: Tue, 30 Jan 2024 23:45:54 +0000
Message-ID: <222817.rc1472124331@nixpkgs.nixlore.dev>
In-Reply-To: <222817.patch.9cf8b8bab36f@nixpkgs.nixlore.dev>
References: <222817@nixpkgs.nixlore.dev> <222817.patch.9cf8b8bab36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222817#discussion_r1472124331
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/python.section.md b/doc/hooks/python.section.md
> @@ -1,3 +1,3 @@
>  # Python {#setup-hook-python}
>  
> -Adds the `lib/${python.libPrefix}/site-packages` subdirectory of each build input to the `PYTHONPATH` environment variable.
> +Adds the `${python.sitePackages}` subdirectory of each build input to the `PYTHONPATH` environment variable.

```suggestion
Adds the `python.sitePackages` subdirectory (i.e. `lib/pythonX.Y/site-packages`) of each build input to the `PYTHONPATH` environment variable.
```
