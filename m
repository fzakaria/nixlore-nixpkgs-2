From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Mon, 09 May 2022 14:58:35 +0000
Message-ID: <171972.c1121214698@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1121214698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid it would make already complex system even more complex. And there are some cases where you want to preserve the environment (e.g. when program re-execs itself). Hardcoding paths [using a patch](https://github.com/NixOS/nixpkgs/blob/3f07689806f360e1525ebc58d74ee90dc80aaf88/pkgs/os-specific/linux/udisks/2-default.nix#L23-L35) will be a lot simpler and cleaner.
