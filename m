From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Sun, 30 May 2021 01:48:28 +0000
Message-ID: <124758.rc642005069@nixpkgs.nixlore.dev>
In-Reply-To: <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev> <124758.patch.d7d8972abd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#discussion_r642005069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,173 @@
> [...]
> +    description = "Official reference compiler for the D language";
> +    homepage = "http://dlang.org/";
> +    # Everything is now Boost licensed, even the backend.
> +    # https://github.com/dlang/dmd/pull/6680
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ ThomasMader lionello ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
> +    # many tests are failing

```suggestion
```
