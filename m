From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Wed, 09 Mar 2022 16:21:41 +0000
Message-ID: <161522.rc822836162@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671079@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r822836162
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-dxvk-compat.patch b/pkgs/misc/dxvk/darwin-dxvk-compat.patch
> @@ -0,0 +1,35 @@
> +Source: https://github.com/marzent/dxvk/commit/65247afe2de5dd6b555b8fdd46dddcdc6325e1d6

It’s also possible the sync primitives patch performs better on Linux, but I lack x86_64-linux systems that are capable of playing games. Someone would need to test and determine whether that were the case (since nix uses a different threading implementation with MinGW that purports to be faster).
