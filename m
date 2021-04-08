From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: the man pages of some binary packages are not linked
Date: Thu, 08 Apr 2021 22:07:09 +0000
Message-ID: <118745.c816261645@nixpkgs.nixlore.dev>
In-Reply-To: <118745@nixpkgs.nixlore.dev>
References: <118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118745#issuecomment-816261645
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made some experiments. The least hacky fix I see (in fact, it reduces the number of hacks) is to remove `extraPrefix = "/share/texmf"` and change the unpack phases accordingly.

I assume there is a reason for using the current `extraPrefix` strategy?
