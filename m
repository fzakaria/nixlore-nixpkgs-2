From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Fri, 02 Apr 2021 23:59:00 +0000
Message-ID: <118364.rc606515008@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.a0d817b48f15@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.a0d817b48f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606515008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/ydotool/default.nix b/pkgs/tools/wayland/ydotool/default.nix
> @@ -1,26 +1,37 @@
> [...]
> +  # cxxopts is a header only library.
> +  # See pull request: https://github.com/ReimuNotMoe/ydotool/pull/105
>    postPatch = ''
>      substituteInPlace CMakeLists.txt --replace \
> -      "-static" \
> -      ""
> +      "PUBLIC cxxopts" \
> +      "PUBLIC"

```suggestion
      "PUBLIC cxxopts" "PUBLIC"
```
