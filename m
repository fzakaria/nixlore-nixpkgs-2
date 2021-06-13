From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g203-led: init at 20210508-git
Date: Sun, 13 Jun 2021 18:46:07 +0000
Message-ID: <126729.rc650562852@nixpkgs.nixlore.dev>
In-Reply-To: <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
References: <126729@nixpkgs.nixlore.dev> <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126729#discussion_r650562852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g203-led/default.nix b/pkgs/tools/misc/g203-led/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDescription = ''
> +      Allows you to control the LED lighting of your G203 Prodigy
> +      or G203 LightSync Mouse programmatically.
> +      Inspired by and based on g810-led.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ r-burns ];
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/smasty/g203-led";
```
