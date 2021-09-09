From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scryer-prolog fails to build on Linux (non-NixOS)
Date: Thu, 09 Sep 2021 02:35:55 +0000
Message-ID: <137149.c915712829@nixpkgs.nixlore.dev>
In-Reply-To: <137149@nixpkgs.nixlore.dev>
References: <137149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137149#issuecomment-915712829
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its a distro-agnostic issue
the reason it happens in because the lexical core that the latest scryer-prolog release uses is old and incompatible with new rust releases.

Could you file a issue upstream about maybe releasing a new version since the issue is fixed in master?
