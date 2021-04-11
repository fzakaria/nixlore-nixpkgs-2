From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Sun, 11 Apr 2021 21:17:31 +0000
Message-ID: <118444.rc611247237@nixpkgs.nixlore.dev>
In-Reply-To: <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r611247237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-uHN3nplQOMuBeQIxAocCVqwnmJUQZL67+iXLhQ7onps=";
> +  };
> +
> +  # doCheck = false;
> +  checkInputs = [ pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
