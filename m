From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] rust: 1.45 -> 1.46.0
Date: Wed, 23 Sep 2020 11:59:15 +0000
Message-ID: <96890.r494581035@nixpkgs.nixlore.dev>
In-Reply-To: <96890@nixpkgs.nixlore.dev>
References: <96890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96890#pullrequestreview-494581035
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`firefox`, `thunderbird` and `thunderbird-78` are built successfully with latest `rustPackages_1_46_0`.
We can remove the override (rust 1.44) in `all-packages.nix` at line 20463, 23292 and 23300.
