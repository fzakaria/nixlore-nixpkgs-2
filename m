From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography: Fix CVE-2020-25659
Date: Wed, 28 Oct 2020 13:36:37 +0000
Message-ID: <101929.c717937638@nixpkgs.nixlore.dev>
In-Reply-To: <101929@nixpkgs.nixlore.dev>
References: <101929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101929#issuecomment-717937638
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ancient Python 2 world

The issue they're _trying to_ fix here (they say themselves their API doesn't really allow it) is older than python 2.0, so we might as well backport stuff like this.
