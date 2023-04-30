From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-touchpad-switch: init at 1.0.7
Date: Sun, 30 Apr 2023 17:26:38 +0000
Message-ID: <229145.rc1181266317@nixpkgs.nixlore.dev>
In-Reply-To: <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
References: <229145@nixpkgs.nixlore.dev> <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229145#discussion_r1181266317
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/etc
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tuxedocomputers/tuxedo-touchpad-switch";
> +    description =
> +      "A Driver to enable and disable the touchpads on TongFang/Uniwill laptops";

```suggestion
    description = "A Driver to enable and disable the touchpads on TongFang/Uniwill laptops";
    homepage = "https://github.com/tuxedocomputers/tuxedo-touchpad-switch";
```
