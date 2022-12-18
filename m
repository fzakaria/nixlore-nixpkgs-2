From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankisyncd: 2.2.0 -> 2.4.0
Date: Sun, 18 Dec 2022 07:51:13 +0000
Message-ID: <204267.rc1051548054@nixpkgs.nixlore.dev>
In-Reply-To: <204267.patch.130512cc258e@nixpkgs.nixlore.dev>
References: <204267@nixpkgs.nixlore.dev> <204267.patch.130512cc258e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204267#discussion_r1051548054
X-GitHub-Login: sikmir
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

Is there any reason to use `pkgs`?
