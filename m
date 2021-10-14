From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: a 'x86_64-darwin' with features {} is required to build '/nix/store/....-pandoc-2.14.0.2.drv', but I am a 'aarch64-darwin'
Date: Thu, 14 Oct 2021 14:42:45 +0000
Message-ID: <140816.c943426662@nixpkgs.nixlore.dev>
In-Reply-To: <140816@nixpkgs.nixlore.dev>
References: <140816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140816#issuecomment-943426662
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed `extra-platforms = aarch64-darwin x86_64-darwin` to compile x86 apps on m1. Sorry, forgot to close the issue
