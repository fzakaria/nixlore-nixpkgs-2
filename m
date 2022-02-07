From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.titlecase: fix version number
Date: Mon, 07 Feb 2022 02:51:26 +0000
Message-ID: <158433.rc800285008@nixpkgs.nixlore.dev>
In-Reply-To: <158433.patch.33bdf12cebfc@nixpkgs.nixlore.dev>
References: <158433@nixpkgs.nixlore.dev> <158433.patch.33bdf12cebfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158433#discussion_r800285008
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/titlecase/default.nix b/pkgs/development/python-modules/titlecase/default.nix
> @@ -20,6 +21,12 @@ buildPythonPackage rec {
>      sha256 = "169ywzn5wfzwyknqavspkdpwbx31nycxsxkl7iywwk71gs1lskkw";
>    };
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = "${version}";

```suggestion
  SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
