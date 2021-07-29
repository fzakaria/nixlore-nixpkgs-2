From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 29 Jul 2021 12:03:59 +0000
Message-ID: <131891.rc679087873@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r679087873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook preInstall
> +    install -D makeicns $out/bin/makeicns
> +  '';
> +
> +  meta = with lib; {
> +    description = "Creation of icns files from other image types";
> +
> +    longDescription = ''


```suggestion
    description = "Creation of icns files from other image types";
    longDescription = ''
```
