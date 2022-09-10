From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 1.2.0 -> 1.2.1
Date: Sat, 10 Sep 2022 18:15:11 +0000
Message-ID: <190684.rc967686073@nixpkgs.nixlore.dev>
In-Reply-To: <190684.patch.3e02e3e723d3@nixpkgs.nixlore.dev>
References: <190684@nixpkgs.nixlore.dev> <190684.patch.3e02e3e723d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190684#discussion_r967686073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -1,21 +1,32 @@
>  { lib
>  , fetchFromGitHub
> -, buildGoModule
> +, buildGo118Module
>  }:
> -buildGoModule rec {
> +buildGo118Module rec {

```suggestion

buildGoModule rec {
```
In the meantime go 1.18 is the default.
