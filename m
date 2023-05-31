From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Wed, 31 May 2023 11:01:52 +0000
Message-ID: <229309.c1569978433@nixpkgs.nixlore.dev>
In-Reply-To: <229309@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#issuecomment-1569978433
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think as https://github.com/kanidm/kanidm/issues/1677 is resolved now, we could just try to fetchpatch https://github.com/kanidm/kanidm/commit/466acb472934e625875925efc0f00a46820e8bf6 and revert @RaitoBezarius changes to the test logic.
