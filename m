From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.11.0 -> 0.12.0
Date: Thu, 04 Feb 2021 20:14:41 +0000
Message-ID: <111846.rc570514943@nixpkgs.nixlore.dev>
In-Reply-To: <111846.patch.6acddf8d0104@nixpkgs.nixlore.dev>
References: <111846@nixpkgs.nixlore.dev> <111846.patch.6acddf8d0104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111846#discussion_r570514943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -7,53 +7,31 @@
> [...]
> -
> -# udpater
> -, writers, vgo2nix }:
> +, transcodingSupport ? true, ffmpeg }:
>  
>  assert transcodingSupport -> ffmpeg != null;
>  
>  let

```suggestion
```
