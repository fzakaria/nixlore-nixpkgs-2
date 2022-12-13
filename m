From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norminette: init at 3.3.51
Date: Tue, 13 Dec 2022 16:25:21 +0000
Message-ID: <205188.rc1047400605@nixpkgs.nixlore.dev>
In-Reply-To: <205188.patch.27fefe56f4bd@nixpkgs.nixlore.dev>
References: <205188@nixpkgs.nixlore.dev> <205188.patch.27fefe56f4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205188#discussion_r1047400605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/norminette/default.nix b/pkgs/development/tools/norminette/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "42School";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-JpWziUKZPOD+AwiYeHR7e0B9l3XKNNp+XQkZEvynKGY=";
> +  };
> +
> +  checkInputs = with python3Packages; [
> +    pytest

```suggestion
    pytestCheckHook
```
