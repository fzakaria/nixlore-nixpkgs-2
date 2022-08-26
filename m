From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 09:37:28 +0000
Message-ID: <188002.rc955861158@nixpkgs.nixlore.dev>
In-Reply-To: <188002.patch.f3e20dbfb08a@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.patch.f3e20dbfb08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r955861158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -67,19 +67,14 @@ in
>    };
>  
>    brotli = {
> -    src = let gitsrc = pkgs.fetchFromGitHub {
> +    src = fetchFromGitHub {
>        name = "brotli";

```suggestion
```
