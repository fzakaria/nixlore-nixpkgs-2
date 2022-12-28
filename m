From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: init at 2.0.3-543
Date: Wed, 28 Dec 2022 10:05:30 +0000
Message-ID: <208086.rc1058230894@nixpkgs.nixlore.dev>
In-Reply-To: <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
References: <208086@nixpkgs.nixlore.dev> <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208086#discussion_r1058230894
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, stdenv
> +, at-spi2-core
> +, autoPatchelfHook
> +, wrapGAppsHook
> +}:
> +
> +let
> +  mirror = "https://dldir1.qq.com/qqfile/qq/QQNT/50eed662";

This is used only once. Probably better to include it in `url` and make the structure simpler.
