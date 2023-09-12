From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.26.0 -> 1.27.0
Date: Tue, 12 Sep 2023 15:54:18 +0000
Message-ID: <254728.rc1323253725@nixpkgs.nixlore.dev>
In-Reply-To: <254728.rc1323047184@nixpkgs.nixlore.dev>
References: <254728@nixpkgs.nixlore.dev> <254728.rc1323047184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254728#discussion_r1323253725
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -3,13 +3,13 @@ let
>    short_hash = "63b9742";

I'm not exactly happy with the complexity of the update script. The short_hash has nothing to do with the functionalities of the software, and is barely informational (as the version/tag already maps to the specified commit), I would rather have it dropped. If you insist on keeping it however, you may use `nix-update` to handle half of the work (including updating vendorHash).
