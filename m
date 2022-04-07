From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Thu, 07 Apr 2022 17:25:52 +0000
Message-ID: <166452.c1092007023@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1092007023
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I'd simply disable the svg support `if stdenv.isDarwin` for now. Preferably with a comment explaining why.

We should probably notify upstream of this, but their phabricator instance https://phab.enlightenment.org/ is a bit annoying about getting an account.
