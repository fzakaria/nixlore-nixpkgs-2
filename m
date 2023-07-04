From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Tue, 04 Jul 2023 14:42:25 +0000
Message-ID: <241481.rc1252119981@nixpkgs.nixlore.dev>
In-Reply-To: <241481.patch.77fb83341106@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev> <241481.patch.77fb83341106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#discussion_r1252119981
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "kubo";
> -  version = "0.20.0"; # When updating, also check if the repo version changed and adjust repoVersion below
> +  version = "0.21.0"; # When updating, also check if the repo version changed and adjust repoVersion below
>    rev = "v${version}";
>  
>    passthru.repoVersion = "13"; # Also update kubo-migrator when changing the repo version

```suggestion
  passthru.repoVersion = "14"; # Also update kubo-migrator when changing the repo version
```
