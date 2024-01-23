From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Tue, 23 Jan 2024 13:51:16 +0000
Message-ID: <200120.c1906103313@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1906103313
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also go with my PR, as the deb package has everything in the correct place by default.

Sold! I'll close my PR then. Thanks!


> I wonder why your derivation has much more patching than mine... Edit: I see you were not using autoPatchelfHook

Yeah, I had issues with `libmpv` using `autoPatchelfHook`, so I took the longest route :)
