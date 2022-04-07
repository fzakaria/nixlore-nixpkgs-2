From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] home-assistant: 2022.3.8 -> 2022.4.0
Date: Thu, 07 Apr 2022 01:15:15 +0000
Message-ID: <167560.c1090978534@nixpkgs.nixlore.dev>
In-Reply-To: <167560@nixpkgs.nixlore.dev>
References: <167560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167560#issuecomment-1090978534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The home-assistant dependency generation does not yet handle extra requires, so we need to propagate those unconditionally right now.

It shouldn't be too hard to handle extra requires.
But we'd need more information that what's provided by nix-env. Any suggestion which nix command could be used for that?
