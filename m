From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 31 Oct 2023 20:28:46 +0000
Message-ID: <181866.rc1378132168@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1378132168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    makeWrapper $out/share/xu4 $out/bin/xu4 --chdir $out/share
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://xu4.sourceforge.net/";
> +    description = "Remake of the computer game Ultima IV";
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];  # aarch64 won't compile

```suggestion
    platforms = [ "x86_64-linux" ];
```
