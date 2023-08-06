From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrrtest: init at 2.1.0
Date: Sun, 06 Aug 2023 23:07:18 +0000
Message-ID: <247396.rc1285273459@nixpkgs.nixlore.dev>
In-Reply-To: <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
References: <247396@nixpkgs.nixlore.dev> <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247396#discussion_r1285273459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vrrtest/default.nix b/pkgs/tools/video/vrrtest/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "vrrtest";
> +    description = "Tool testing variable refresh rates";
> +    homepage = "https://github.com/Nixola/VRRTest";
> +    license = licenses.zlib;
> +    platforms = platforms.all;

```suggestion
    inherit (love.meta) platforms;
```
