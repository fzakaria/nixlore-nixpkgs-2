From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Mon, 21 Feb 2022 07:39:43 +0000
Message-ID: <161146.r888291903@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#pullrequestreview-888291903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though it's not like I really read each line.

I know the `ocaml-ng` parts are old, but they seem to be removed directly, without passing through the `throw` phase.  And I can't see why; it doesn't match the commit description.
