From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easypdkprog: init at 1.2
Date: Sat, 27 Jun 2020 18:30:31 +0000
Message-ID: <91671.rc446553870@nixpkgs.nixlore.dev>
In-Reply-To: <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
References: <91671@nixpkgs.nixlore.dev> <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91671#discussion_r446553870
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/easypdkprog/default.nix b/pkgs/development/tools/misc/easypdkprog/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "easy-pdk-programmer-software";
> +    rev = "3a557ccef00feb9ac3aa20c5984c158370f77cd7";
> +    sha256 = "06bn86rd57ff567l0ipx38raih0zll3y16lg5fpn7c601a9jldps";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    cp easypdkprog $out/bin/

```suggestion
    install -Dm755 -t $out/bin easypdkprog
```
