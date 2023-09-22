From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 11:13:44 +0000
Message-ID: <256601.rc1334243364@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334243364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  srtp' = srtp.overrideAttrs (old: rec {
> +    mesonFlags = old.mesonFlags ++ [
> +      "-Ddefault_library=static"
> +    ];
> +  });
> +in
> +stdenv.mkDerivation rec {

```suggestion
llvmPackages_14.stdenv.mkDerivation rec {
```
