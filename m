From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Sun, 29 May 2022 23:07:40 +0000
Message-ID: <170781.rc884336243@nixpkgs.nixlore.dev>
In-Reply-To: <170781.patch.fb57eed4b5fe@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev> <170781.patch.fb57eed4b5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#discussion_r884336243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2image/default.nix b/pkgs/development/python-modules/pdf2image/default.nix
> @@ -4,13 +4,18 @@ buildPythonPackage rec {
> [...]
> +  propagatedBuildInputs = [ pillow ];
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "d58ed94d978a70c73c2bb7fdf8acbaf2a7089c29ff8141be5f45433c0c4293bb";
>    };
>  
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
