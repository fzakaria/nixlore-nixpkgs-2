From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 98 uses incorrect wmclass
Date: Mon, 21 Mar 2022 13:30:22 +0000
Message-ID: <165107.c1073900178@nixpkgs.nixlore.dev>
In-Reply-To: <165107@nixpkgs.nixlore.dev>
References: <165107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165107#issuecomment-1073900178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Arch, which prompted the change, sets `MOZ_APP_REMOTINGNAME` at build time:

https://github.com/archlinux/svntogit-packages/blob/f067fdeb7a391dfe955db8b65629d4ef85d6dfbb/trunk/PKGBUILD#L72
