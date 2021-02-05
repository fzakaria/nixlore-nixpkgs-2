From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 3.8.1 -> 5.1
Date: Fri, 05 Feb 2021 12:38:27 +0000
Message-ID: <101287.c774008387@nixpkgs.nixlore.dev>
In-Reply-To: <101287@nixpkgs.nixlore.dev>
References: <101287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101287#issuecomment-774008387
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Coda-Coda Thanks for reporting. I can reproduce this, when running from a pure nix-shell. The reason seems xdg-utils is missing from the runtime deps. I'll pick this up and bump to 5.2.
