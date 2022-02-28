From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Mon, 28 Feb 2022 07:54:11 +0000
Message-ID: <161964.c1053982147@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053982147
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mouse and keyboard work for me by default but USB storage doesn't. `uas` is required. For encrypted wifi, `ccm` is required. I also set `unprivilegedUsernsClone = true;` to make Electron work. It's very helpful if these information can be add to the wiki.
