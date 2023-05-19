From: "jamesdbrock" <jamesdbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Python_dvc_=E2=80=98platformdirs=E2=80=99_has_no_attribute_?= =?utf-8?q?=E2=80=98site=5Fcache=5Fdir=E2=80=99?=
Date: Fri, 19 May 2023 08:53:21 +0000
Message-ID: <232790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232790
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CMCDragonkai thanks for packaging `dvc`.

In __nixpkgs-unstable__ `dvc` currently has this problem:

https://discuss.dvc.org/t/module-platformdirs-has-no-attribute-site-cache-dir/1636

```
$ dvc add asset
ERROR: unexpected error - module 'platformdirs' has no attribute 'site_cache_dir'
```

Do you know what to do about this?

https://github.com/NixOS/nixpkgs/blob/582e084ca3c1a96fc19765280d09678f972fac16/pkgs/applications/version-management/dvc/default.nix#LL58C8-L58C8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232790
