From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 14:45:35 +0000
Message-ID: <217684.rc1114425491@nixpkgs.nixlore.dev>
In-Reply-To: <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.patch.566b3e38ab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114425491
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-jrKauDkgDyEJOLl25yeGgJDHOirDIPNgQi/z0wVNRD4=";
> +  };
> +
> +  buildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

`with python3.pkgs;` is no longer needed with the change mentioned above

```suggestion
  propagatedBuildInputs = [
```
