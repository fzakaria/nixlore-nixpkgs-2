From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test leaves around result link with a flake configuration
Date: Sun, 24 Apr 2022 22:18:18 +0000
Message-ID: <170000.c1107928913@nixpkgs.nixlore.dev>
In-Reply-To: <170000@nixpkgs.nixlore.dev>
References: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000#issuecomment-1107928913
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I'd think as well. I haven't looked too closely yet either, but I would assume that for switch/boot, the temp link stays around until all the operations are done, which means there's always at least one gc root to the new configuration.
