From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 0.19.2 -> 0.20
Date: Thu, 23 Jun 2022 14:07:00 +0000
Message-ID: <178259.c1164452789@nixpkgs.nixlore.dev>
In-Reply-To: <178259@nixpkgs.nixlore.dev>
References: <178259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178259#issuecomment-1164452789
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freecad now expectedly [fails in master](https://hydra.nixos.org/eval/1768435?filter=freecad&compare=1768387&full=#tabs-still-succeed) after the pyside2 update. This PR fixes it.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- freecad
