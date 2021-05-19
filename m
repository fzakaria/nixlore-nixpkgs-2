From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: update tests to adapt to matplotlib and sphinx upgrades
Date: Wed, 19 May 2021 16:42:52 +0000
Message-ID: <123698.c844279190@nixpkgs.nixlore.dev>
In-Reply-To: <123698@nixpkgs.nixlore.dev>
References: <123698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123698#issuecomment-844279190
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage uses Sphinx 3.1.0, and a Sphinx upgrade (#119648) just graduated from staging-next as well. The new version sprinkles a bunch of `` around, which looks like a harmless change, so I just updated Sage test expectations for that too.
