From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-edge init at 98.0.1108.56
Date: Sun, 20 Feb 2022 19:10:11 +0000
Message-ID: <161064.r888074669@nixpkgs.nixlore.dev>
In-Reply-To: <161064@nixpkgs.nixlore.dev>
References: <161064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161064#pullrequestreview-888074669
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing to evaluate on ofborg, because aliases are being used

`at_spi2_atk` and the other at_spi2_ are aliases. Check pkgs/top-level/aliases.nix and replace the aliases with their actual values.
