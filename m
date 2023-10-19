From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 10.114.26-2 -> 10.118.5-2
Date: Thu, 19 Oct 2023 21:33:55 +0000
Message-ID: <258429.rc1366148811@nixpkgs.nixlore.dev>
In-Reply-To: <258429.patch.93d7c04dac8a@nixpkgs.nixlore.dev>
References: <258429@nixpkgs.nixlore.dev> <258429.patch.93d7c04dac8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258429#discussion_r1366148811
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -18,7 +18,7 @@
>  }:
>  
>  let
> -  version = "10.114.26-2";
> +  version = "10.117.21-2";

this attr can be moved out of the let once the unneeded tarball attr is removed.
