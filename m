From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 84.0.4147.135 -> 85.0.4183.83
Date: Wed, 26 Aug 2020 00:14:05 +0000
Message-ID: <96308.c680337583@nixpkgs.nixlore.dev>
In-Reply-To: <96308@nixpkgs.nixlore.dev>
References: <96308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96308#issuecomment-680337583
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chromium` builds and tests fine on `x86_64-linux`. However, `nixosTests.chromium` doesn't build at this commit. It looks to be an unrelated problem with `extra-utils` in `stage-1.nix`
