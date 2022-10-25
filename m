From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Tue, 25 Oct 2022 19:37:27 +0000
Message-ID: <197408.c1291044895@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1291044895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the downgrade would undo some security fixes; see PR #195264
... which is also why we backported this problem to 22.05.
