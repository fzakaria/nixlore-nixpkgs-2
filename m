From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brasero: displays generinc icon when Alt-Tab'ing in Gnome
Date: Fri, 10 Jul 2020 15:27:43 +0000
Message-ID: <92585.c656735104@nixpkgs.nixlore.dev>
In-Reply-To: <92585@nixpkgs.nixlore.dev>
References: <92585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92585#issuecomment-656735104
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that supports my guess that it has to do with Linux’s weird `argv[0]` treatment for scripts.

I suspect the reason is possible license incompatibility. Using a wrapper would allow users to add cdrtools without rebuilding brasero itself.

So either we need to merge them if license allows it (not sure what the consensus is these days) or fix the wrapper.
