From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Create state directory with correct owner.
Date: Wed, 09 Sep 2020 20:07:33 +0000
Message-ID: <97592.c689792249@nixpkgs.nixlore.dev>
In-Reply-To: <97592@nixpkgs.nixlore.dev>
References: <97592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97592#issuecomment-689792249
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked that question on https://github.com/NixOS/nixpkgs/issues/97546. It would be nice to fix and remove the tmpfiles rule instead. However I created this as the quick fix that we know works. It is weird because the config does give chrony a capability, but then runs as root anyways.
