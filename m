From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatekeeper: 3.12.0 -> 3.13.0
Date: Tue, 15 Aug 2023 07:54:35 +0000
Message-ID: <249129.rc1294296298@nixpkgs.nixlore.dev>
In-Reply-To: <249129.patch.ea3df1934f44@nixpkgs.nixlore.dev>
References: <249129@nixpkgs.nixlore.dev> <249129.patch.ea3df1934f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249129#discussion_r1294296298
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/gatekeeper/default.nix b/pkgs/applications/networking/cluster/gatekeeper/default.nix
> @@ -2,17 +2,19 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , installShellFiles
> +, gatekeeper
> +, testers

```suggestion
, testers
```
Where is this dependency used?
