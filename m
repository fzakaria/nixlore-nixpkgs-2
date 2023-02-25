From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Sat, 25 Feb 2023 13:45:03 +0000
Message-ID: <216864.c1445123609@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1445123609
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nixos.wiki/wiki/Debug_Symbols for a write up about how to use separate debug info, and https://github.com/edolstra/dwarffs and https://github.com/symphorien/nixseparatedebuginfod for third party projects that make this easier to deal with.

One of the main appeal of separate debug info is that you only download them when you use them, and in the case of root they are sizeable.
