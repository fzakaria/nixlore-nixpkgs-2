From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.14.1 -> 1.14.2
Date: Tue, 12 Sep 2023 14:59:56 +0000
Message-ID: <253783.c1715895244@nixpkgs.nixlore.dev>
In-Reply-To: <253783@nixpkgs.nixlore.dev>
References: <253783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253783#issuecomment-1715895244
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case it looks like the derivation has [code that only runs if the platform `isLinux`](https://github.com/r-ryantm/nixpkgs/blob/87cf41e15445ef06cf13d9abe67a38dfc5cce63f/pkgs/tools/security/vault/default.nix#L36-L39) - seems like that could easily affect the resulting hash?

@Chili-Man does this sound right?
