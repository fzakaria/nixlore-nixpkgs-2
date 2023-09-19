From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting NFS volumes stopped working
Date: Tue, 19 Sep 2023 00:18:03 +0000
Message-ID: <255803.c1724652664@nixpkgs.nixlore.dev>
In-Reply-To: <255803@nixpkgs.nixlore.dev>
References: <255803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255803#issuecomment-1724652664
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo [has ran into the same problem](https://bugs.gentoo.org/914204). In that bug, someone bisected the kernel and identified the patch that @nevivurn mentioned as the culprit.

This link to a kernel patch that fixes the issue was also posted and verified to work: https://www.spinics.net/lists/linux-fsdevel/msg249428.html
