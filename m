From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.replay: init at 1.2.0
Date: Tue, 12 Oct 2021 21:09:26 +0000
Message-ID: <141065.rc727506352@nixpkgs.nixlore.dev>
In-Reply-To: <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
References: <141065@nixpkgs.nixlore.dev> <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141065#discussion_r727506352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -23,4 +23,6 @@ lib.makeScope newScope (self: with self; {
>  
>    pure = callPackage ./pure.nix { };
>  
> +  replay = callPackage ./replay.nix { };
> +

```suggestion
```
