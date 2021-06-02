From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 13:08:30 +0000
Message-ID: <125372.c853012690@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853012690
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does anything speak against writing a standalone function which accepts a machine as parameter and then runs this, and which is only defined in shell context and not nix-build context?

My central fear is that the `Machine` class grows more and more complex and due to Python's nature of everything being public automatically etc. everything we add becomes the defacto-Machine-interface no matter if designed for this or not.
