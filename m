From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sun, 16 Oct 2022 11:48:20 +0000
Message-ID: <195562.c1279953308@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279953308
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds about right. And since we also allow defaults/examples (I don't see any reason to treat defaults differently from examples in this matter) to be documentation strings instead of Nix expressions, we need `_type` to tell them apart, so we are back to my suggestion [above](https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279717828).
