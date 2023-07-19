From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Wed, 19 Jul 2023 22:33:16 +0000
Message-ID: <244417.rc1268747904@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1268747904
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> +  doCheck = false;
>  
>    meta = {
>      description = "Command-line tooling for Radicle, a decentralized code collaboration network";
>      homepage = "https://radicle.xyz";
> -    license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [ amesgen ];
> +    license = lib.licenses.mit;

```suggestion
    license = [ lib.licenses.mit lib.licenses.asl20 ];
```
https://github.com/radicle-dev/heartwood#license
