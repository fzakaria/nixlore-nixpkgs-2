From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-pass: init at 1.2.0
Date: Mon, 26 Apr 2021 19:38:49 +0000
Message-ID: <120770.rc620594051@nixpkgs.nixlore.dev>
In-Reply-To: <120770.patch.0db1ac4ec26f@nixpkgs.nixlore.dev>
References: <120770@nixpkgs.nixlore.dev> <120770.patch.0db1ac4ec26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120770#discussion_r620594051
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/plasma-pass/default.nix b/pkgs/tools/security/plasma-pass/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    qt5.qtbase
> +    qt5.qtdeclarative
> +  ];
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +
> +  meta = with lib; {
> +    description = "a Plasma applet to access password from pass, the standard UNIX password manager";

```suggestion
    description = "A Plasma applet to access passwords from pass, the standard UNIX password manager";
```
