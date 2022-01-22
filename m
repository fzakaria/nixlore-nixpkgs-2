From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Sat, 22 Jan 2022 08:29:02 +0000
Message-ID: <155897.c1019101763@nixpkgs.nixlore.dev>
In-Reply-To: <155897@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#issuecomment-1019101763
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now that I disabled *some* of the tests, others (that were previously passing) started to fail.. I think it will be easier to skip all of them on darwin, until the two broken tests are fixed.
