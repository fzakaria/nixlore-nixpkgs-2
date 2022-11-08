From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox won't build with extensionPack
Date: Tue, 08 Nov 2022 15:35:30 +0000
Message-ID: <163831.c1307411355@nixpkgs.nixlore.dev>
In-Reply-To: <163831@nixpkgs.nixlore.dev>
References: <163831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163831#issuecomment-1307411355
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gentoo has also hit this bug: https://bugs.gentoo.org/787572
> 
> Their solution was to update kbuild.

So updating kbuild did not help for us, unfortunately. But we are also using the **hardened** kernel. Will validate whether this triggers the issue.
