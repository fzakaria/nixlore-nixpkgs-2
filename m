From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spleeter: init at 2.2.2
Date: Sat, 07 Aug 2021 23:50:25 +0000
Message-ID: <133039.rc684691154@nixpkgs.nixlore.dev>
In-Reply-To: <133039.patch.a3c68a733caa@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev> <133039.patch.a3c68a733caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039#discussion_r684691154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/norbert/default.nix b/pkgs/development/python-modules/norbert/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1hr030a8wgb5ndvlcng7ng0cjs1ggnb9vbmp9dwkjyyswn1ga1jd";
> +  };
> +
> +  propagatedBuildInputs = [ scipy ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  preCheck = ''

```suggestion
  postPatch  = ''
```
