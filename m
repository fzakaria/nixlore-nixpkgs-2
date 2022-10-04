From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Tue, 04 Oct 2022 21:15:49 +0000
Message-ID: <189102.rc987336942@nixpkgs.nixlore.dev>
In-Reply-To: <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r987336942
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,33 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "wander";
> -  version = "0.7.0";
> +  version = "0.8.0";
> +
> +  # wander embeds commitSHA into version information
> +  commitSHA = "94e61b57f353b7b28abf9c9d088319a2d98ecbfa";

```suggestion
```
The bot won't be able to update this `commitSHA` unless you make an update script. But then, you'd increase the upkeep burden for maintainers (update scripts are messy). I suggest you leave it out. (It is the easiest solution of all.)
