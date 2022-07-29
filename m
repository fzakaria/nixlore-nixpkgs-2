From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyte: 0.8.0 -> 0.8.1
Date: Fri, 29 Jul 2022 13:33:10 +0000
Message-ID: <183379.rc933271591@nixpkgs.nixlore.dev>
In-Reply-To: <183379.patch.ffe37ca4f7f4@nixpkgs.nixlore.dev>
References: <183379@nixpkgs.nixlore.dev> <183379.patch.ffe37ca4f7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183379#discussion_r933271591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyte/default.nix b/pkgs/development/python-modules/pyte/default.nix
> @@ -1,12 +1,19 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "selectel";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-gLvsW4ou6bGq9CxT6XdX+r2ViMk7z+aejemrdLwJb3M=";
>    };
>  
>    nativeBuildInputs = [ pytest-runner ];

```suggestion
```
please patch that requirement for it out. It is not working in the sandbox.
