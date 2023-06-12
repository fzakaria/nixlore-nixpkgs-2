From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix URL for nix.conf
Date: Mon, 12 Jun 2023 14:58:13 +0000
Message-ID: <237282.c1587516324@nixpkgs.nixlore.dev>
In-Reply-To: <237282@nixpkgs.nixlore.dev>
References: <237282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237282#issuecomment-1587516324
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's supposed to redirect you. Does that not work in your case?

It doesn't, because I have JS disabled 🌞.  Enabled JS temporarily on the site and the redirect worked.

This redirect clearly needs JS to work because it is based on the URL fragment, so that's fine, but I think we might as well update the docs to be correct anyway.
