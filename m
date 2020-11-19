From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: unbreak
Date: Thu, 19 Nov 2020 17:43:01 +0000
Message-ID: <104273.c730532859@nixpkgs.nixlore.dev>
In-Reply-To: <104273@nixpkgs.nixlore.dev>
References: <104273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104273#issuecomment-730532859
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don‘t underestimate the raw undocumented powers of `fetchpatch`. It e.g. has `includes` and `excludes` lists as optional parameters. It sounds like they could have helped in this context.
