From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Fri, 13 Nov 2020 22:10:55 +0000
Message-ID: <97682.c727060997@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-727060997
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @8573, wouldn't it be better to use the [security.allowUserNamespaces](https://nixos.org/manual/nixos/stable/options.html#opt-security.allowUserNamespaces) option rather than `boot.kernel.sysctl."kernel.unprivileged_userns_clone" = 1;` ?

Edit: Nvm, has no effect on this issue.
