From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to enable `CONFIG_DEBUG_INFO=y` `CONFIG_DEBUG_INFO_BTF=y` in the kernel
Date: Wed, 06 Oct 2021 20:49:03 +0000
Message-ID: <136515.c937106976@nixpkgs.nixlore.dev>
In-Reply-To: <136515@nixpkgs.nixlore.dev>
References: <136515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136515#issuecomment-937106976
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. My guess is that the pattern is to do something like this: https://github.com/NixOS/nixpkgs/blob/1d88d6faedf9255f2fcb30b1e9b1065f4524ddf4/pkgs/top-level/linux-kernels.nix#L421

... assuming certain kernel versions (of certain flavors) have option enabled.

To look at the config option itself should be possible (after all the kernel config as a whole seems to be a derivation) but I don't know how.
