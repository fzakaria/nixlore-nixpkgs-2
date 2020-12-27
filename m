From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultralist: rename from todolist, update
Date: Sun, 27 Dec 2020 16:07:44 +0000
Message-ID: <100447.rc549130241@nixpkgs.nixlore.dev>
In-Reply-To: <100447.patch.5b82aad3f98d@nixpkgs.nixlore.dev>
References: <100447@nixpkgs.nixlore.dev> <100447.patch.5b82aad3f98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100447#discussion_r549130241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -738,6 +738,8 @@ mapAliases ({
>  
>    gcc-snapshot = throw "Marked as broken for >2 years, additionally this 'snapshot' pointed to a fairly old one from gcc7.";
>  
> +  todolist = throw "todolist is now ultralist.";

```suggestion
  todolist = throw "todolist is now ultralist."; # added 2020-12-27
```
