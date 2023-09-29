From: "rumpelsepp" <rumpelsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallia: 1.1.4 -> 1.3.0
Date: Fri, 29 Sep 2023 08:59:01 +0000
Message-ID: <257633.c1740548267@nixpkgs.nixlore.dev>
In-Reply-To: <257633@nixpkgs.nixlore.dev>
References: <257633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257633#issuecomment-1740548267
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems also be an issue with pydantic during the check phase.

Yes; it seems that pydantic 2 is not yet in nixpkgs. pydantic 2 is not api compatible to pydantic 1.
