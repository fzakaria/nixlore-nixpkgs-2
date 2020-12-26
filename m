From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix cross-compilation
Date: Sat, 26 Dec 2020 15:21:49 +0000
Message-ID: <107606.rc549003097@nixpkgs.nixlore.dev>
In-Reply-To: <107606.rc548974749@nixpkgs.nixlore.dev>
References: <107606@nixpkgs.nixlore.dev> <107606.rc548974749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107606#discussion_r549003097
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -1,4 +1,5 @@
>  { stdenv
> +, pkgs

It'd be best to have an explanatory comment then.
