From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabai: 3.3.4 -> 3.3.10
Date: Thu, 29 Jul 2021 08:36:18 +0000
Message-ID: <131911.rc678944398@nixpkgs.nixlore.dev>
In-Reply-To: <131911.patch.058d420ffb55@nixpkgs.nixlore.dev>
References: <131911@nixpkgs.nixlore.dev> <131911.patch.058d420ffb55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131911#discussion_r678944398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,17 +1,23 @@
> [...]
> +
> +  src =
> +    fetchFromGitHub {
> +      owner = "koekeishiya";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "1gd88s3a05qvvyjhk5wpw1crb7p1gik1gdxn7pv2vq1x7zyvzvph";
> +    };

```suggestion
  src = fetchFromGitHub {
    owner = "koekeishiya";
    repo = pname;
    rev = "v${version}";
    sha256 = "1gd88s3a05qvvyjhk5wpw1crb7p1gik1gdxn7pv2vq1x7zyvzvph";
  };
```
