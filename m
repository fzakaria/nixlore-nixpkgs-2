From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.5.2 -> 2022.7.1
Date: Mon, 25 Jul 2022 09:31:08 +0000
Message-ID: <182768.rc928662715@nixpkgs.nixlore.dev>
In-Reply-To: <182768.rc928457580@nixpkgs.nixlore.dev>
References: <182768@nixpkgs.nixlore.dev> <182768.rc928457580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182768#discussion_r928662715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -2,18 +2,18 @@
> [...]
> +  version = "2022.7.1";
>  
>    src = fetchFromGitHub {
>      owner  = "cloudflare";
>      repo   = "cloudflared";
>      rev    = version;
> -    hash   = "sha256-xE/Bc+6Ob2u4tQQoykoaa8MhFH2czwz5rMABUqfXNMM=";
> +    sha256   = "sha256-kc6+jn4eTCw37u+kPJdx/kxiaj8MnIddDbUFpPfWdlw=";

```suggestion
    hash   = "sha256-kc6+jn4eTCw37u+kPJdx/kxiaj8MnIddDbUFpPfWdlw=";
```
