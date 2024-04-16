From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 18:18:54 +0000
Message-ID: <244908.rc1567776527@nixpkgs.nixlore.dev>
In-Reply-To: <244908.patch.a6aa2cfc68e8@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev> <244908.patch.a6aa2cfc68e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#discussion_r1567776527
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcery/package.nix b/pkgs/by-name/so/sourcery/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      platform = "macosx_10_9_universal2";
> +      hash = "sha256-XYq49h0KVUGLXeu5mfdlONjpRqmmmp4L5mWTweF/8g8=";
> +    };
> +  }.${stdenv.system} or (throw "Unsupported platform ${stdenv.system}");
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "sourcery";
> +  version = "1.15.0";

```suggestion
  version = "1.16.0";
```
