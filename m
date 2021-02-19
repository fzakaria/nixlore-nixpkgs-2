From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove system config kernel parameter
Date: Fri, 19 Feb 2021 21:18:04 +0000
Message-ID: <113570.c782358362@nixpkgs.nixlore.dev>
In-Reply-To: <113570@nixpkgs.nixlore.dev>
References: <113570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113570#issuecomment-782358362
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't you think that unindenting the generated bash code will make it harder to read the resulting script (which can become necessary when e.g. debugging a system)?

ah right, I trusted the editorconfig plugin to do the right thing when normalizing. Feel free to revert the relevant commit (0e8d7f9b3dabef47226a63654d4bba08aa438972) for now, its not the important part of this pr.
