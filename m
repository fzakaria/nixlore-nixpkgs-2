From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbreak nixosTests.hocker-fetchdocker
Date: Mon, 24 Aug 2020 16:05:07 +0000
Message-ID: <96075.c679218467@nixpkgs.nixlore.dev>
In-Reply-To: <96075@nixpkgs.nixlore.dev>
References: <96075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96075#issuecomment-679218467
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, the test itself shouldn't need external network access since pulling from the registry should happen outside of the VM. Thanks for the ticket and I'll take a look when I have some free time today or tomorrow.
