From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:16:55 +0000
Message-ID: <227401.r1399647743@nixpkgs.nixlore.dev>
In-Reply-To: <227401@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#pullrequestreview-1399647743
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So far, I have only done a nix code review and not tested it (neither do I run maddy). And while to code itself seems fine, I think the configuration style is the best of what would be possible in NixOS modules.

Further more, I'd kinda like to see a integration with `security.acme` so that users will only need to pass the acmeDomains whose certificates need to be included and let the module handle permissions, service dependencies and so on. A full-fledged `security.acme` integration (aka. `enableAme` to auto request and use certificates instead of having the user manually specify them manually) would also be neat, but that is probably wishful thinking.

The non-removable `tls off` is the biggest active merge blocker for me.
