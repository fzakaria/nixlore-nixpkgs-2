From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxtools: 2.2.1 -> unstable-2021-12-23; tntnet: 2.2.1 -> unstable-2021-03-29
Date: Sat, 27 Aug 2022 20:36:49 +0000
Message-ID: <172976.rc956621157@nixpkgs.nixlore.dev>
In-Reply-To: <172976.patch.6e39dc3430e6@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev> <172976.patch.6e39dc3430e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976#discussion_r956621157
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxtools/default.nix b/pkgs/development/libraries/cxxtools/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/maekitalo/cxxtools";
>      description = "Comprehensive C++ class library for Unix and Linux";
> -    platforms = lib.platforms.linux ;
> -    license = lib.licenses.lgpl21;
> -    maintainers = [ lib.maintainers.juliendehos ];
> +    platforms = platforms.linux;
> +    license = licenses.lgpl21;

```suggestion
    license = licenses.lgpl21Plus;
```
