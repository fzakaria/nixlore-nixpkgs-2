From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtsystems: init at unstable-2019-01-03
Date: Sun, 05 Mar 2023 17:08:28 +0000
Message-ID: <214179.rc1125701696@nixpkgs.nixlore.dev>
In-Reply-To: <214179.patch.a7d5904ab99a@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev> <214179.patch.a7d5904ab99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179#discussion_r1125701696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtsystems/default.nix b/pkgs/development/libraries/qtsystems/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Qt Systems";
> +    homepage = "https://github.com/qt/qtsystems";
> +    license = with licenses; [ lgpl3Only /* or */ gpl2Plus ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
all other qt things are also unix
