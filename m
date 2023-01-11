From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: postpone checks after install
Date: Wed, 11 Jan 2023 07:46:14 +0000
Message-ID: <210096.r1243418464@nixpkgs.nixlore.dev>
In-Reply-To: <210096@nixpkgs.nixlore.dev>
References: <210096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210096#pullrequestreview-1243418464
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also looks good to me! This is actually a much more robust end-to-end test that trying to "check" that everything works while still in the build directory anyway—at the cost of a small bit of code duplication that I can pretty easily tweak to keep in sync if ever necessary.

Reviewed-by: alerque <alerque@users.noreply.github.com>
