From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Thu, 25 Feb 2021 15:43:22 +0000
Message-ID: <114131.c785996664@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-785996664
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So surely the answer is don't use anonymous modules?

Edit: oh, for what it's worth, just because the module isn't in nixpkgs, doesn't mean it's de-facto anonymous. None of the ones in my flake are - I had to ensure that to make manual building work
