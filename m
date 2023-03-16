From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: clean up the eval-config interface
Date: Thu, 16 Mar 2023 19:11:24 +0000
Message-ID: <220743.c1472601989@nixpkgs.nixlore.dev>
In-Reply-To: <220743@nixpkgs.nixlore.dev>
References: <220743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220743#issuecomment-1472601989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS has neither a good, nor public-and-documented entrypoint for Nix expressions to evaluate a NixOS configuration.

I should maybe tone this down a bit, because `<nixpkgs/nixos>` _is mentioned_ in a CLI context a couple of times. It is just not explicitly documented as some thing you can call from an expression. That is a bit implied though.

Nonetheless, there's no _reference documentation_ for the NixOS evaluation entrypoint; it's all scattered about as part of the documentation for specific use cases.
