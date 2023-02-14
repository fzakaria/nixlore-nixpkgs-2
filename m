From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvnamer: fix building on all platforms
Date: Tue, 14 Feb 2023 10:16:13 +0000
Message-ID: <215749.rc1105580562@nixpkgs.nixlore.dev>
In-Reply-To: <215749.rc1103453501@nixpkgs.nixlore.dev>
References: <215749@nixpkgs.nixlore.dev> <215749.rc1103453501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215749#discussion_r1105580562
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tvnamer/default.nix b/pkgs/tools/misc/tvnamer/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , python3
> +, python3Packages

Thanks, I used this change and is part of the new version.
