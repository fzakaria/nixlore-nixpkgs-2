From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Wed, 03 Aug 2022 02:18:32 +0000
Message-ID: <183613.c1203406740@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#issuecomment-1203406740
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binding to 0.0.0.0 is a nice to have for those who want it, but this should definitely not be the default. Making your machine reachable over the network should be a conscious decision. I didn't think that people might want it, but how about making the hostname configurable ? (and default to 127.0.0.1)
