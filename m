From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paros: init at 3.2.13
Date: Sat, 06 Aug 2022 17:47:15 +0000
Message-ID: <185031.rc939555599@nixpkgs.nixlore.dev>
In-Reply-To: <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
References: <185031@nixpkgs.nixlore.dev> <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185031#discussion_r939555599
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/paros/default.nix b/pkgs/tools/security/paros/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      A Java based HTTP/HTTPS proxy for assessing web application vulnerability.
> +      It supports editing/viewing HTTP messages on-the-fly. Other featuers include
> +      spiders, client certificate, proxy-chaining, intelligent scanning for XSS
> +      and SQL injections etc.
> +    '';
> +    homepage = "https://sourceforge.net/projects/paros/";
> +    license = with licenses; [ clArtistic asl20 bsd3 lgpl21Only ];
> +    # Project is built from source with binary dependencies

I think this is self-evident.
```suggestion
```
