From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bip_utils: 1.4.0 -> 1.5.0
Date: Fri, 02 Oct 2020 20:46:55 +0000
Message-ID: <99419.c702950100@nixpkgs.nixlore.dev>
In-Reply-To: <99419@nixpkgs.nixlore.dev>
References: <99419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99419#issuecomment-702950100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change itself LGTM. Can you move the `src` to `fetchFromGitHub` and try to enable tests?

Result of `nixpkgs-review pr 99419` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python37Packages.bip_utils
- python38Packages.bip_utils
