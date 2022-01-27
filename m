From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 22:31:33 +0000
Message-ID: <157046.r865476260@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#pullrequestreview-865476260
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

hiya! that's a pretty good attempt for a first module :)

few more high-level things:
 - there's a bunch of periods missing in descriptions
 - descriptions are not markdown, they're docbook. you'll have to use docbook markup :(
 - headscale seems to integrate a letsencrypt client. could we reuse `security.acme` functionality for this, or does it *have* to run its own client? would be nice to reuse existing modules instead of duplicating that (security-relevant) effort.
