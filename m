From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 12:51:22 +0000
Message-ID: <196478.rc998167817@nixpkgs.nixlore.dev>
In-Reply-To: <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev> <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#discussion_r998167817
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waynergy/default.nix b/pkgs/tools/wayland/waynergy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace waynergy.desktop --replace "Exec=/usr/bin/waynergy" "Exec=$out/bin/waynergy"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A synergy client for Wayland compositors";
> +    longDescription = ''
> +    A synergy client for Wayland compositors
> +    '';

```suggestion
    longDescription = ''
      A synergy client for Wayland compositors
    '';
```
