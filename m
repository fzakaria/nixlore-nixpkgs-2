From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 23:04:17 +0000
Message-ID: <94746.rc466051302@nixpkgs.nixlore.dev>
In-Reply-To: <94746.patch.74ddece7310b@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev> <94746.patch.74ddece7310b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#discussion_r466051302
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -53,7 +55,7 @@
>  
>  # dependencies requires for stable backports
>  
> -, rust-cbindgen_0_14_1

Last nitpick: SInce we are touching these lines how about we merge this block with the one above at line 19-22? Would be more consistent and we wouldn't have two "blocks" for backports :)
