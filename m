From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Sat, 08 May 2021 11:54:16 +0000
Message-ID: <119452.c835325013@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-835325013
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ydlr rather than remove it I converted it to use `rebar3WithPlugins`. WDYT? There aren't many derivations which use `buildRebar3` in `nixpkgs` (and none use the `compilePorts` option) so it's a bit hard to test these changes unfortunately!
