From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Fri, 20 Aug 2021 19:54:33 +0000
Message-ID: <133495.rc693186000@nixpkgs.nixlore.dev>
In-Reply-To: <133495.patch.c2b804dcda44@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev> <133495.patch.c2b804dcda44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#discussion_r693186000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -66,6 +66,8 @@ mapAliases ({
>    badtouch = authoscope; # Project was renamed, added 20210626
>    bar-xft = lemonbar-xft;  # added 2015-01-16
>    bashCompletion = bash-completion; # Added 2016-09-28
> +  bash_5 = bash;
> +  bashInteractive_5 = bashInteractive;

```suggestion
  bash_5 = bash; # added 2021-08-20
  bashInteractive_5 = bashInteractive; # added 2021-08-20
```
