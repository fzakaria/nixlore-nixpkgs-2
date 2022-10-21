From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaup: init at unstable-2019-10-16
Date: Fri, 21 Oct 2022 11:06:42 +0000
Message-ID: <196389.rc1001663088@nixpkgs.nixlore.dev>
In-Reply-To: <196389.patch.eac67059ddf2@nixpkgs.nixlore.dev>
References: <196389@nixpkgs.nixlore.dev> <196389.patch.eac67059ddf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196389#discussion_r1001663088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/yaup/default.nix b/pkgs/applications/networking/yaup/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    longDescription = ''
> +      Portmapping made easy.
> +      Portforward your incoming traffic to a specified local ip.
> +      Mostly used for IPv4.
> +    '';
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;

```suggestion
    # ld: unknown option: --export-dynamic
    broken = stdenv.isDarwin;
    platforms = platforms.all;
```
