From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 14:46:17 +0000
Message-ID: <226343.rc1167957919@nixpkgs.nixlore.dev>
In-Reply-To: <226343.r1386979371@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.r1386979371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167957919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix
> @@ -0,0 +1,23 @@
> [...]
> +}:
> +# Fetchzip doesn't recognize the crx file as zip.
> +runCommand "vencord-extension" {
> +  version = "1.1.5";
> +  meta.license = lib.licenses.gpl3Only;
> +  VENCORD_CRX_URL = "https://clients2.google.com/service/update2/crx?response=redirect&acceptformat=crx2,crx3&prodversion=109.0&x=id%3Dcbghhgpcnddeihccjmnadmkaejncjndb%26installsource%3Dondemand%26uc";
> +  outputHash = "sha256-lovKwzBa4IMKDZ4TR6lv9pzWV7Vjm1FXG8ZRv4dZ9IM=";
> +  outputHashAlgo = "sha256";

```suggestion
```
that should be implied by outputHash
