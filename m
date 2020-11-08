From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwidtrees: 1.0.2 -> 1.0.3
Date: Sun, 08 Nov 2020 23:09:23 +0000
Message-ID: <103149.c723679992@nixpkgs.nixlore.dev>
In-Reply-To: <103149@nixpkgs.nixlore.dev>
References: <103149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103149#issuecomment-723679992
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mock really shouldn't be getting propagated though.

could just apply https://github.com/pazz/urwidtrees/commit/ed39dbc4fc67b0e0249bf108116a88cd18543aa9 and remove mock from the expression, altogether
