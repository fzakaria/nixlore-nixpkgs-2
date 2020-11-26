From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Thu, 26 Nov 2020 18:47:51 +0000
Message-ID: <96873.rc531187934@nixpkgs.nixlore.dev>
In-Reply-To: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r531187934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,15 +1,31 @@
> [...]
> +    owner = "robotframework";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0drsw2jm6qlx9j15lj71l5bwgmsqa36pcqq61rk02xy6zvsp68dd";
>    };
>  
> +  propagatedBuildInputs = [
> +    tkinter xmlschema docutils pygments pyyaml enum34 enum-compat pillow lxml ];

```suggestion
  propagatedBuildInputs = [ tkinter xmlschema docutils pygments pyyaml enum34 enum-compat pillow lxml ];
```
