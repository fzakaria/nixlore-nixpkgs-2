From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wad: init at 0.4.6
Date: Tue, 29 Dec 2020 16:41:12 +0000
Message-ID: <107876.rc549771644@nixpkgs.nixlore.dev>
In-Reply-To: <107876.patch.21b8aaa7ad23@nixpkgs.nixlore.dev>
References: <107876@nixpkgs.nixlore.dev> <107876.patch.21b8aaa7ad23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107876#discussion_r549771644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wad/default.nix b/pkgs/tools/security/wad/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      application behind that URL, from the OS and web server level, to the
> +      programming platform and frameworks, as well as server- and client-side
> +      applications, tools and libraries.
> +    '';
> +    homepage = "https://github.com/CERN-CERT/WAD";
> +    # wad is GPLv3+, wappalyzer source is MIT
> +    license = with licenses; [ gpl3Plus mit ];
> +    platforms = platforms.all;

```suggestion
```

This is set by buildPythonApplication already and should only be set if the scope is smaller than all.
