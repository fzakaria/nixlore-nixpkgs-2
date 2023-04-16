From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 14:45:45 +0000
Message-ID: <226343.rc1167957831@nixpkgs.nixlore.dev>
In-Reply-To: <226343.r1386979371@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.r1386979371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167957831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix
> @@ -0,0 +1,23 @@
> +{
> +  runCommand,
> +  lib,
> +  curl,
> +  p7zip,
> +}:
> +# Fetchzip doesn't recognize the crx file as zip.

```suggestion
# fetchzip doesn't recognize the crx file as zip.
```
please try setting name to something that ends in zip and then it should work
