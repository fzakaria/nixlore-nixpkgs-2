From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Sun, 06 Oct 2024 04:20:42 +0000
Message-ID: <160300.c2395287773@nixpkgs.nixlore.dev>
In-Reply-To: <160300@nixpkgs.nixlore.dev>
References: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-2395287773
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been fixed in #334859 , please just set `boot.binfmt.preferStaticEmulators = true;`
