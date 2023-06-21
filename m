From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway test flaky, blocks channel updates
Date: Wed, 21 Jun 2023 01:47:13 +0000
Message-ID: <238642.c1599947489@nixpkgs.nixlore.dev>
In-Reply-To: <238642@nixpkgs.nixlore.dev>
References: <238642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238642#issuecomment-1599947489
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where do you see this? Looking through https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sway.x86_64-linux/all I only see successful builds (apart from the cancelled builds and dependency failures)

Some of the “cancelled” builds are cancelled due to it timing-out, e.g. https://hydra.nixos.org/build/218931684 and https://hydra.nixos.org/build/219234504; the reason there may be unrelated, though. Indeed most appear to be non-timeout cancellations.
