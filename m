From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 13 Feb 2024 17:21:58 +0000
Message-ID: <194475.c1942048814@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#issuecomment-1942048814
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Is there anything keeping this from getting merged? It looks like the last review was almost a year ago. It's not clear which of the comments are blocking and which aren't. This functionality is widely requested and we should take it over the line, either by merging this PR or #288430.

2. I'm not entirely sure of the semantics with this approach. I noticed that the examples use `overrideAttrs` — does that replace/remove the existing `overrideAttrs` functionality?
