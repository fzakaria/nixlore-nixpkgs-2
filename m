From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 20:01:18 +0000
Message-ID: <141284.c940401741@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940401741
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't care about MiBs on my main partition but, on my 512MiB boot partition, I'm a bit stingy about 9MiB extra in every initrd.

By disabling BTF, initrd size is back to normal AFAICT.

I would absolutely not mind having this feature enabled by default if the other distros do so aswell. My main issue is that it bloats every ZFS user's /boot/ by multiple MiB unnecessarily.
