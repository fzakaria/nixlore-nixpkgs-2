From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 18:13:00 +0000
Message-ID: <177036.c1151445657@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036#issuecomment-1151445657
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All paths in the derivation are assumed to be dependencies. A scan is done over the binary to figure out dependencies.

To really make this work, you might have to add a new output called source or something like that.
