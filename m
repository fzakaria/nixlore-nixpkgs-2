From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Thu, 22 Apr 2021 01:39:49 +0000
Message-ID: <120128.rc618008692@nixpkgs.nixlore.dev>
In-Reply-To: <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r618008692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/termsyn/default.nix b/pkgs/data/fonts/termsyn/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    install -m 644 -D *.psfu -t "$out/share/kbd/consolefonts"
> +    mkfontdir "$out/share/fonts/local"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Monospaced font based on terminus and tamsyn";
> +    homepage = "https://sourceforge.net/projects/termsyn/";
> +    licenses = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Plus;
```
