From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Wed, 19 Jan 2022 19:00:09 +0000
Message-ID: <155669.r857225385@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#pullrequestreview-857225385
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like you're way overcomplicating things :D it's a convenience function, it doesn't have to do everything. a `{ name, pkgs, default /* path in pkgs */, example ? null }` signature would cover at least 90% of uses.
