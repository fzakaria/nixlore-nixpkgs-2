From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pdfminer-six: 20220506 -> 20220524
Date: Thu, 26 May 2022 01:47:48 +0000
Message-ID: <174426.c1138055559@nixpkgs.nixlore.dev>
In-Reply-To: <174426@nixpkgs.nixlore.dev>
References: <174426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174426#issuecomment-1138055559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also have to change all references to `pdfminer` to `pdfminer-six` so ofborg doesn't complain about the usage of aliases.
