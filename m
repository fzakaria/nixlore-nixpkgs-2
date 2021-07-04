From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Sun, 04 Jul 2021 01:17:10 +0000
Message-ID: <128921.rc663429778@nixpkgs.nixlore.dev>
In-Reply-To: <128921.patch.1188245f1001@nixpkgs.nixlore.dev>
References: <128921@nixpkgs.nixlore.dev> <128921.patch.1188245f1001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921#discussion_r663429778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      * extract signatures from a signed APK to a directory
> +      * patch previously extracted signatures onto an unsigned APK
> +      * compare two APKs with different signatures (requires apksigner)
> +    '';
> +    homepage = "https://github.com/obfusk/apksigcopier";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = [ maintainers.obfusk ];
> +    platforms = platforms.unix;

```suggestion
```
