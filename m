From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-unikey: init at 5.0.7
Date: Mon, 24 Jan 2022 20:12:33 +0000
Message-ID: <154699.rc791115201@nixpkgs.nixlore.dev>
In-Reply-To: <154699.patch.64bf3158dd1b@nixpkgs.nixlore.dev>
References: <154699@nixpkgs.nixlore.dev> <154699.patch.64bf3158dd1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154699#discussion_r791115201
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx5-unikey";
> +    rev = version;
> +    sha256 = "BFIqMmjIC29Z4rATZEf+qQWrULU9Wkuk6WOUXDEPO10=";
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules qt5.wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
```
