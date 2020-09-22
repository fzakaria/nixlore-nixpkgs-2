From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] rust: 1.45 -> 1.46.0
Date: Tue, 22 Sep 2020 15:14:46 +0000
Message-ID: <96890.c696787826@nixpkgs.nixlore.dev>
In-Reply-To: <96890@nixpkgs.nixlore.dev>
References: <96890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96890#issuecomment-696787826
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that we still lock `firefox` and `thunderbird` on `rustPackages_1_44`.
Do they actually work on 1.46? I think the `musl` issue mentioned should not block this.
If they are built successfully with 1.46, at least we can remove rust 1.44 from nixpkgs.

EDIT:  `firefox` and `thunderbird` are built successfully with `rustPackages_1_46`
