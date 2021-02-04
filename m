From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/venus: drop module since quite old and gets no updates
Date: Thu, 04 Feb 2021 10:26:42 +0000
Message-ID: <111714.r583243481@nixpkgs.nixlore.dev>
In-Reply-To: <111714@nixpkgs.nixlore.dev>
References: <111714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111714#pullrequestreview-583243481
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since we're removing the module and the package, I'd rather those be in two separate commits. First, the package removal, then the module removal. Also, there should be an `aliases.nix` addition for the package that `throw`s.
