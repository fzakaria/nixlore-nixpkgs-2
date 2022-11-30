From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 30 Nov 2022 20:20:08 +0000
Message-ID: <200718.c1332693263@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1332693263
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great! I will take over the documentation in the Nix manual.

Suggestions for the contentious function name: `getSubpathBetween` and its friend `existsSubpathBetween` (or `hasSubpathBetween`, which doesn't really english).

The names are a bit long, but the `FromTo` bit in your proposal really throws me off even if I understand what you mean and why you did it.

Another shorter form that I thought of, which leaves more information implicit and lends itself for currying: `subpathFrom` and `existsSubpathFrom`
