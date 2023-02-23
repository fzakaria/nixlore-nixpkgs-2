From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Thu, 23 Feb 2023 19:29:42 +0000
Message-ID: <216710.rc1116155533@nixpkgs.nixlore.dev>
In-Reply-To: <216710.patch.ff8fd21304e9@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev> <216710.patch.ff8fd21304e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#discussion_r1116155533
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -355,6 +357,11 @@ or
>  is also set. This is useful when the target-host connection to cache.nixos.org
>  is faster than the connection between hosts.
>  .
> +.It Fl -no-auto-sudo

Isn't everything in the script automatic?

```suggestion
.It Fl -no-sudo
```
