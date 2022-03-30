From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline: default to readline81 instead of readline6
Date: Wed, 30 Mar 2022 04:10:03 +0000
Message-ID: <151090.c1082600378@nixpkgs.nixlore.dev>
In-Reply-To: <151090@nixpkgs.nixlore.dev>
References: <151090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151090#issuecomment-1082600378
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also found that `psql` from `postgresql_13` behaves poorly on aarch64-darwin with old readline, so I'm looking at this again. I've rebased it onto current staging.

I don't think I have the resources to test this effectively. Do we send this to staging and see what hydra shows up?
