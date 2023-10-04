From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Wed, 04 Oct 2023 16:02:06 +0000
Message-ID: <258502.c1747209526@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#issuecomment-1747209526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't find any tests for the existing linux-builder.

I think you're right about that. Unfortunately it's tricky to test this one. It's only defined for darwin as of yet, and it seems that we'd need nested virtualization to make such a test work. That's assuming nix-darwin though - maybe something can be improvised with a `nix --store $PWD/local-store -j 0` call instead?
