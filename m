From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: current system in binfmt.emulatedSystems breaks with Too many levels of symbolic links
Date: Fri, 03 Mar 2023 20:05:27 +0000
Message-ID: <218465.c1454067001@nixpkgs.nixlore.dev>
In-Reply-To: <218465@nixpkgs.nixlore.dev>
References: <218465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218465#issuecomment-1454067001
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way to fix this would be to use `type = types.listOf (types.enum [ ... ]);` but it would have to be kept up to date manually
