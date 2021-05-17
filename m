From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Mon, 17 May 2021 17:20:22 +0000
Message-ID: <98983.rc633716561@nixpkgs.nixlore.dev>
In-Reply-To: <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r633716561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -1,92 +1,28 @@
> [...]
> +  doCheck = false;
>  
>    meta = with lib; {
>      homepage = "https://github.com/buchgr/bazel-remote";
>      description = "A remote HTTP/1.1 cache for Bazel";
>      license = licenses.asl20;
>      maintainers = [ maintainers.uri-canva ];
>      platforms = platforms.darwin ++ platforms.linux;

```suggestion
```

set by buildGoModule.
