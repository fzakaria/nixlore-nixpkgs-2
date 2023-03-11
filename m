From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 16:28:59 +0000
Message-ID: <220664.rc1133116531@nixpkgs.nixlore.dev>
In-Reply-To: <220664.patch.f12931cc6864@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.patch.f12931cc6864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133116531
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hase/default.nix b/pkgs/games/hase/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace "$out/share/applications/hase.desktop" \
> +      --replace "Exec=hase" "Exec=$out/bin/hase"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
