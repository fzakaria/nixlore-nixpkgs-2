From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Wed, 18 Nov 2020 12:02:30 +0000
Message-ID: <100833.c729633932@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-729633932
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unstable` (or other variants like `minimal` or `full`) should come *before* the version. That way `nix-env` sees it as a separate package and won't try to upgrade to it. E.g. `firefox-unstable-84.0` is a different package from `firefox-83.0`, whereas `firefox-84.0-unstable` is a more recent version of the same package as `firefox-83.0`.
