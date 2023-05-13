From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Sat, 13 May 2023 09:33:40 +0000
Message-ID: <225191.c1546607619@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1546607619
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I'm still missing answers to some important questions here.

1. Would this be a useful step towards obtaining a binary-free bootstrap of modern GNAT?  If so, how far away are we from such a bootstrap?  That would sidestep my concerns about packaging compilers only used by unmaintained software, because it provides another reason to keep it around.
2. > @tlaurion has anybody tried backporting the libgfxinit (the only gnat-using part of coreboot) from a recent coreboot back to 4.11? Since it's written in a completely different language (Ada) than the rest of coreboot (C) the interfaces should be well-defined.
