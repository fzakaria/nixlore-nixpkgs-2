From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Thu, 11 Nov 2021 02:00:38 +0000
Message-ID: <145307.c965922787@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-965922787
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Send your config

Sorry I should have sent this earlier, I was trying to bisect it to see if I could pinpoint the problem.

I think it's because the bcachefs kernel is marked as broken in unstable.

https://github.com/YellowOnion/nixos-config
