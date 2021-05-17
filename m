From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Mon, 17 May 2021 16:09:10 +0000
Message-ID: <123305.rc633667269@nixpkgs.nixlore.dev>
In-Reply-To: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev> <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#discussion_r633667269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  cleanPhase = ''
> +    cd brcupsconfig
> +    make clean
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "http://www.brother.com/";

```suggestion
    homepage = "https://www.brother.com/";
```
