From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: 5.8.1 -> 5.9 && add artturin to maintainers
Date: Tue, 31 May 2022 16:54:57 +0000
Message-ID: <174721.c1142384536@nixpkgs.nixlore.dev>
In-Reply-To: <174721@nixpkgs.nixlore.dev>
References: <174721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174721#issuecomment-1142384536
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds fine here, but then in the $out/bin there's two zsh executables `zsh-5.9` and `zsh`, both are identical. Do you think we could link one of them to the other?

fedora, openSUSE, and debian delete it
https://salsa.debian.org/debian/zsh/-/blob/debian/debian/rules#L142
https://src.fedoraproject.org/rpms/zsh/blob/rawhide/f/zsh.spec#_108
