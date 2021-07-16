From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Fri, 16 Jul 2021 00:25:41 +0000
Message-ID: <130248.c881091382@nixpkgs.nixlore.dev>
In-Reply-To: <130248@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#issuecomment-881091382
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue I noticed is the closure size of mkvtoolnix-cli went from 81M to 463M, but I'm not sure if this is due to the version change. Maybe Qt being included in the cli?

That is correct - it is. That's a change in this version. Qt is needed for its MIME type support.
