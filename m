From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparrow: 1.7.0 -> 1.7.1
Date: Tue, 15 Nov 2022 16:52:32 +0000
Message-ID: <201321.rc1023038130@nixpkgs.nixlore.dev>
In-Reply-To: <201321.patch.cd8a3ee00022@nixpkgs.nixlore.dev>
References: <201321@nixpkgs.nixlore.dev> <201321.patch.cd8a3ee00022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201321#discussion_r1023038130
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/default.nix b/pkgs/applications/blockchains/sparrow/default.nix
> @@ -5,7 +5,7 @@
>  , makeDesktopItem
>  , copyDesktopItems
>  , autoPatchelfHook
> -, openjdk18
> +, openjdk19

In #199802, I'm making 19 the default, so you could just switch it to use `openjdk` (unversioned).  That way it'll get future security updates automatically.
