From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Tue, 30 May 2023 14:36:27 +0000
Message-ID: <234811.rc1210382490@nixpkgs.nixlore.dev>
In-Reply-To: <234811.rc1210344658@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev> <234811.rc1210344658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#discussion_r1210382490
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -74,6 +83,7 @@ in
>            User = cfg.user;
>            StateDirectory = "ntfy-sh";
>  
> +          DynamicUser = true;

short answer yes.
long answer https://unix.stackexchange.com/questions/635027/systemd-dynamicuser-vs-user
(I didn't know before this PR that you could use both together).
