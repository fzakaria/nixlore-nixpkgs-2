From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest: 5.12.12 -> 5.13
Date: Sat, 03 Jul 2021 07:40:47 +0000
Message-ID: <128785.c873363755@nixpkgs.nixlore.dev>
In-Reply-To: <128785@nixpkgs.nixlore.dev>
References: <128785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128785#issuecomment-873363755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably also have helped if the broken kernel modules like the Nvidia one were marked as such as part of this bump.

How are we going to warn about that though? Eval warnings for everybody using _latest and an OOT module?
