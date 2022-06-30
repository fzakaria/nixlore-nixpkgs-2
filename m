From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] Update modsecurity packages
Date: Thu, 30 Jun 2022 20:39:05 +0000
Message-ID: <179583.c1171654543@nixpkgs.nixlore.dev>
In-Reply-To: <179583@nixpkgs.nixlore.dev>
References: <179583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179583#issuecomment-1171654543
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nginx build with `modsecurity-nginx` module.  Broken on 22.05 since nginx was switched to pcre2 in 488f5502e6b3c2e303b2912799296bec8dd235a7
