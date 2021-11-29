From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Mon, 29 Nov 2021 22:29:37 +0000
Message-ID: <147845.c982082630@nixpkgs.nixlore.dev>
In-Reply-To: <147845@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#issuecomment-982082630
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise users of the package are unable to augment it with `overrideAttrs ... { preInstall = ... }` and are forced to copy the installPhase. pre and post hooks are no longer implicit when defining a phase as `*Phase = "...";` but must be supplied explicitly.
