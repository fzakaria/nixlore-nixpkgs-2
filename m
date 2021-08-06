From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 21.05
Date: Fri, 06 Aug 2021 09:45:05 +0000
Message-ID: <132840.c894141786@nixpkgs.nixlore.dev>
In-Reply-To: <132840@nixpkgs.nixlore.dev>
References: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840#issuecomment-894141786
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Thanks! Looks like they've already agreed on a patch for this: https://gist.github.com/joanbm/4a9d392e6f2d45c93ef434bda78174e5. I'll set aside some time to learn how the nvidia package works and figure out how to patch it downstream this weekend.

@vcunat Hrm, it does look like it. If that's the nixos stance on this we should at least document this isn't supported, remove the nvidia package from `linuxPackages_latest` or put it behind a force flag or something. I also think maintaining a separate project to patch the driver whenever this happens looks totally doable, considering that others are already writing such patches :)
