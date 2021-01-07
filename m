From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gauche:_0.9.9_=E2=86=92_0.9.10?=
Date: Thu, 07 Jan 2021 20:20:19 +0000
Message-ID: <106679.rc553566777@nixpkgs.nixlore.dev>
In-Reply-To: <106679.patch.47de48f60047@nixpkgs.nixlore.dev>
References: <106679@nixpkgs.nixlore.dev> <106679.patch.47de48f60047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106679#discussion_r553566777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gauche/boot.nix b/pkgs/development/interpreters/gauche/boot.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.9.9";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/gauche/Gauche-${version}.tgz";
> +    sha256 = "1yzpszhw52vkpr65r5d4khf3489mnnvnw58dd2wsvvx7499k5aac";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig texinfo ];

```suggestion
  nativeBuildInputs = [ pkg-config texinfo ];
```
