From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.nbconvert: clean up
Date: Sat, 25 Jun 2022 00:55:52 +0000
Message-ID: <171735.c1166158269@nixpkgs.nixlore.dev>
In-Reply-To: <171735@nixpkgs.nixlore.dev>
References: <171735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171735#issuecomment-1166158269
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, IIRC there were some nasty circular dependency issues and this was the cleanest possible solution AFAICT. I guess `sage -n` must not have had tests?
