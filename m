From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.check-manifest: 0.48 -> 0.49
Date: Mon, 13 Feb 2023 19:04:19 +0000
Message-ID: <216139.c1428496205@nixpkgs.nixlore.dev>
In-Reply-To: <216139@nixpkgs.nixlore.dev>
References: <216139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216139#issuecomment-1428496205
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabaff did you try to make it working with python 3.11 as well?

Some builds are failing because `gpgme` is failing on Python 3.11. Python 3.11 is not supported yet.

> Also, did it work before your change?

No, https://hydra.nixos.org/build/208750916
