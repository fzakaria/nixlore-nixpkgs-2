From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace '-git' packages with 'unstable-' in version
Date: Wed, 10 Nov 2021 19:06:19 +0000
Message-ID: <145396.rc746905250@nixpkgs.nixlore.dev>
In-Reply-To: <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
References: <145396@nixpkgs.nixlore.dev> <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145396#discussion_r746905250
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildFishPlugin {
>    pname = "foreign-env";
> -  version = "git-20200209";
> +  version = "unstable-20200209";

```suggestion
  version = "unstable-2020-02-09";
```
