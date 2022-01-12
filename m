From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix multiple broken meta.homepage references
Date: Wed, 12 Jan 2022 17:37:00 +0000
Message-ID: <154776.rc783299760@nixpkgs.nixlore.dev>
In-Reply-To: <154776.patch.9120e419f461@nixpkgs.nixlore.dev>
References: <154776@nixpkgs.nixlore.dev> <154776.patch.9120e419f461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154776#discussion_r783299760
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kbreakout.nix b/pkgs/applications/kde/kbreakout.nix
> @@ -12,7 +12,7 @@
>  mkDerivation {
>    pname = "kbreakout";
>    meta = {
> -    homepage = "KBreakOut";
> +    homepage = "https://apps.kde.org/de/kbreakout/";

```suggestion
    homepage = "https://apps.kde.org/kbreakout/";
```
otherwise lgtm
