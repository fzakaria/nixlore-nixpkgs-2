From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: init at 8.0.3
Date: Sat, 06 May 2023 22:21:18 +0000
Message-ID: <230346.rc1186752972@nixpkgs.nixlore.dev>
In-Reply-To: <230346.r1415822981@nixpkgs.nixlore.dev>
References: <230346@nixpkgs.nixlore.dev> <230346.r1415822981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230346#discussion_r1186752972
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/husky/default.nix b/pkgs/tools/misc/husky/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    hash = "sha256-KoF2+vikgFyCGjfKeaqkC720UVMuvCIn9ApDPKbudsA=";
> +  };
> +
> +  npmDepsHash = "sha256-u1dndTKvInobva+71yI2vPiwrW9vqzAJ2sDAqT9YJsg=";
> +
> +  meta = with lib; {
> +    description = "Git hooks made easy woof";
> +    homepage = "https://github.com/typicode/husky";

```suggestion
    homepage = "https://github.com/typicode/husky";
    changelog = "https://github.com/typicode/husky/releases/tag/v${version}";
```
