From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timeloop: init at unstable-2022-10-28 and accelergy: init at unstable-2022-05-03
Date: Tue, 15 Nov 2022 23:31:23 +0000
Message-ID: <199078.rc1023357667@nixpkgs.nixlore.dev>
In-Reply-To: <199078.patch.8a23ce4e6928@nixpkgs.nixlore.dev>
References: <199078@nixpkgs.nixlore.dev> <199078.patch.8a23ce4e6928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199078#discussion_r1023357667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/timeloop/default.nix b/pkgs/applications/science/computer-architecture/timeloop/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +
> +  installPhase = ''
> +    cp -r ./bin $out
> +    cp -r ./lib $out
> +    cp -r ./problem-shapes $out
> +    cp -r ./doc $out
> +    cp -r ./configs $out

```suggestion
    cp -r ./bin ./lib ./problem-shapes ./doc ./configs $out
```
problem-shapes and configs should go into a subdirectory. doc should go under share
