From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Thu, 07 Dec 2023 06:31:37 +0000
Message-ID: <203480.rc1418453843@nixpkgs.nixlore.dev>
In-Reply-To: <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev> <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#discussion_r1418453843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lttoolbox/default.nix b/pkgs/applications/misc/lttoolbox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +  name = "lttoolbox";
> +  nativeBuildInputs = [
> +    pkgs.autoconf
> +    pkgs.automake
> +    pkgs.pkg-config
> +    pkgs.utf8cpp
> +    pkgs.libtool

```suggestion
    autoconf
    automake
    pkg-config
    utf8cpp
    libtool
```
