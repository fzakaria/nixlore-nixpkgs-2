From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Fri, 04 Aug 2023 11:56:08 +0000
Message-ID: <246923.r1562723676@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#pullrequestreview-1562723676
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you update the documentation for the `manPath` option to mention that it changes the `MANPATH` variable, not the configuration file?

A problem that I see with your approach is that there is no way to set man path via the configuration file now (since `MANPATH` takes precedence as you describe). Maybe we should invent some kind of logic to let the user decide.
