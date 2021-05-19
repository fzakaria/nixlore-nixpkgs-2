From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: make darwin friendly
Date: Wed, 19 May 2021 21:08:03 +0000
Message-ID: <123702.c844474317@nixpkgs.nixlore.dev>
In-Reply-To: <123702@nixpkgs.nixlore.dev>
References: <123702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123702#issuecomment-844474317
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure is from tests. Probably would need additional work to get tests to work (they are disabled by default, only `passthru.tests` runs them).
