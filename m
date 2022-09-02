From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udisks2: don't enable by default
Date: Fri, 02 Sep 2022 08:42:43 +0000
Message-ID: <186028.c1235234565@nixpkgs.nixlore.dev>
In-Reply-To: <186028@nixpkgs.nixlore.dev>
References: <186028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186028#issuecomment-1235234565
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken some NixOS tests.  At least `cagebreak`.  It would probably be good to check tests for other desktop / graphical stuff and see if they also need to explicitly enable udisks after this change.
