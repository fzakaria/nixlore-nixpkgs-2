From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankisyncd: 2.2.0 -> 2.4.0
Date: Fri, 20 Jan 2023 14:16:15 +0000
Message-ID: <204267.rc1082595340@nixpkgs.nixlore.dev>
In-Reply-To: <204267.rc1051548054@nixpkgs.nixlore.dev>
References: <204267@nixpkgs.nixlore.dev> <204267.rc1051548054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204267#discussion_r1082595340
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,62 +1,55 @@
>  { lib
> -, fetchFromGitHub
>  , python3
> -, anki
> +, pkgs

Why was this marked as resolved? What's the reason for using `pkgs` here?
