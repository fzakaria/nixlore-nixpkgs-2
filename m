From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manpages: empty $out/bin
Date: Wed, 12 Jan 2022 21:39:38 +0000
Message-ID: <154761.c1011476629@nixpkgs.nixlore.dev>
In-Reply-To: <154761@nixpkgs.nixlore.dev>
References: <154761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154761#issuecomment-1011476629
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is necessary to get man to find it correctly with nix-shell -p manpages.  Can you test?
