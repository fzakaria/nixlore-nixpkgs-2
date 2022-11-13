From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: 0.4.2 -> 0.4.3
Date: Sun, 13 Nov 2022 11:05:00 +0000
Message-ID: <200681.c1312703394@nixpkgs.nixlore.dev>
In-Reply-To: <200681@nixpkgs.nixlore.dev>
References: <200681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200681#issuecomment-1312703394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [urllib3 roadmap](https://urllib3.readthedocs.io/en/1.26.12/v2-roadmap.html) doesn't mention a date for 2.x, unfortunately. The removal of `urllib3[secure]` will primarily affect modules which are not maintained. 

From my point of view we should not add `urllib3-secure-extra` but simply patch `urllib3[secure]` out in the affected modules.
