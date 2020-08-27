From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test*: remove perl test driver
Date: Thu, 27 Aug 2020 05:00:23 +0000
Message-ID: <96396.r476386149@nixpkgs.nixlore.dev>
In-Reply-To: <96396@nixpkgs.nixlore.dev>
References: <96396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96396#pullrequestreview-476386149
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, however could we please address #72964 before merging this? Most of the tests in nixpkgs are rather simple, but as soon as you use Nix to parameterize tests you'll get random failures with black.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
