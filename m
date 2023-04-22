From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Sat, 22 Apr 2023 05:37:42 +0000
Message-ID: <227303.c1518519416@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1518519416
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs.config.firefox bits are removed.

How can we keep it backward compatiible?

> The current programs.firefox.nativeMessagingHosts.{browserpass,bukubrow,tridactylNative,…} options can be removed - it's quite trivial to just add the packages to programs.firefox.nativeMessagingHosts directly.

It's trival to do that, but it may be not trival to know what packages can be added.
