From: "StefanCristian" <StefanCristian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables comment extension missing
Date: Sat, 09 Dec 2023 20:13:39 +0000
Message-ID: <242853.c1848668697@nixpkgs.nixlore.dev>
In-Reply-To: <242853@nixpkgs.nixlore.dev>
References: <242853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242853#issuecomment-1848668697
X-GitHub-Login: StefanCristian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately we cannot elegantly add a dependency to a package to load kernel modules. I'm wondering though how Debian is loading these modules if iptables doesn't load them automatically.

Some distributions have kernel verification which show red/green mark before compiling/installing a package with a kernel module dependency. On Gentoo you can run the verification / preconfiguration step like a dry-run before compiling a package.
