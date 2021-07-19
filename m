From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ode: 0.12 -> 0.16.2
Date: Mon, 19 Jul 2021 22:23:09 +0000
Message-ID: <130644.c882900931@nixpkgs.nixlore.dev>
In-Reply-To: <130644@nixpkgs.nixlore.dev>
References: <130644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130644#issuecomment-882900931
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freecad` builds successfully and `fluxus` was already broken.

`xmoto` was broken by the PR, and the easiest way to fix that is to upgrade it to the latest version. I based on the updated expression on the one now included in the upstream repository: https://github.com/xmoto/xmoto/blob/master/nix/xmoto.nix. I did not include any of the feature flags, since they are discouraged in nixpkgs.
