From: "anibali" <anibali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intellij IDEA: broken git pull/push through ssh due to `GLIBC_ABI_DT_RELR' not found
Date: Thu, 07 Dec 2023 00:42:35 +0000
Message-ID: <250938.c1843947238@nixpkgs.nixlore.dev>
In-Reply-To: <250938@nixpkgs.nixlore.dev>
References: <250938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250938#issuecomment-1843947238
X-GitHub-Login: anibali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue with `jetbrains.pycharm-community` at version 2023.2.3. I'm a complete beginner when it comes to Nix, but it seems like `git` is breaking isolation by finding the system SSH client. I can see that `openssh` is not installed in `/nix/store`, so system `ssh` is the only option.
