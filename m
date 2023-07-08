From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 08 Jul 2023 07:11:36 +0000
Message-ID: <238323.c1626892482@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1626892482
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks sensible to me. Does postLinkSignHook still need to be passed down after #240433?

It's still unprefixed so it will likely cause issues sooner or later. I'll check if the postLinkSignHook override is still necessary.
