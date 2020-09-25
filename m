From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:37:38 +0000
Message-ID: <98769.c699030883@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699030883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of outputs there might be a benefit to a `man` output?

If the manpages are big, sure. If they are just few kB, :woman_shrugging: 

> And also @jtojnar what do you think about the double prefix in the gdb path in the result tree. See my previous previous comment [#98769 (comment)](https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699023002) .

That is normal, IIRC. It will be installed to some directory under `/run/current-system/sw` and GDB will look the full path of ELF in there.
