From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Tue, 07 Feb 2023 02:09:43 +0000
Message-ID: <214196.rc1098102217@nixpkgs.nixlore.dev>
In-Reply-To: <214196.rc1094710357@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev> <214196.rc1094710357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#discussion_r1098102217
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -310,6 +310,8 @@ in
>            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
>          ''}
>  
> +        EnableEscapeCommandline yes
> +

> This change needs to be in its own commit, and ideally it would be exposed as an option.
> 
> Though delaying the second matter is fine by me.

If at all.

What is the reasoning behind reverting this upstream change?

Why is there no explanation whatsoever?
