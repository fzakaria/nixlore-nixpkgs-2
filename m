From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove `with lib;` and friends
Date: Mon, 02 Oct 2023 12:04:14 +0000
Message-ID: <257091.r1652606982@nixpkgs.nixlore.dev>
In-Reply-To: <257091@nixpkgs.nixlore.dev>
References: <257091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257091#pullrequestreview-1652606982
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not going to block this, but I also don't fully agree that `meta = with lib; ` is problematic.

The nix.dev documentation rightfully says

> Do not use with at the top of a Nix file. Explicitly assign names in a let expression.

But many uses removed here are not at the top of a Nix file.
