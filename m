From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.13.7 -> 0.13.9
Date: Fri, 27 Jan 2023 00:40:32 +0000
Message-ID: <212848.rc1088477792@nixpkgs.nixlore.dev>
In-Reply-To: <212848.patch.ab24ecb6f51c@nixpkgs.nixlore.dev>
References: <212848@nixpkgs.nixlore.dev> <212848.patch.ab24ecb6f51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212848#discussion_r1088477792
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -101,6 +103,7 @@ buildPythonPackage rec {
>  
>    preCheck = ''

```suggestion
  # Specifying BOKEH_CDN_VERSION is necessary in order to XXX...
  preCheck = ''
```
