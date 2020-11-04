From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-{aer,aqua} tests take way too long
Date: Wed, 04 Nov 2020 13:38:00 +0000
Message-ID: <102724.c721736455@nixpkgs.nixlore.dev>
In-Reply-To: <102724@nixpkgs.nixlore.dev>
References: <102724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102724#issuecomment-721736455
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer they run relatively quickly locally for me, about 5 mins each.

The issue is probably that they run relatively heavy computations/quantum simulations as part of the unit tests. I've generally disabled all tests that take longer than 10 seconds on my 2011-era desktop (i5-2500), so I don't understand how it's taking > 1 hr other than maybe some issue with multi-thread race conditions in highly parallel systems. 

I'm rebuilding them locally, and will get back.
