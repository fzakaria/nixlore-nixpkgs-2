From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Tue, 11 Aug 2020 08:56:25 +0000
Message-ID: <89769.c671821725@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-671821725
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a pre-compiled application doesn’t run on Debian, Ubuntu, Fedora, CentOS, or RHEL, it would be a very strange pre-compiled application indeed. It’s possible that some of them might want the `unicode = false` variant (which is not a problem, just something that would need to be selected)—though I doubt those are working with the current symlink setup, since `libncurses.so.N` and `libncursesw.so.N` are [not binary compatible](https://github.com/mirror/ncurses/blob/v6.2/README#L78-L80).
