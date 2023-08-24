From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Thu, 24 Aug 2023 00:00:54 +0000
Message-ID: <251060.r1592565140@nixpkgs.nixlore.dev>
In-Reply-To: <251060@nixpkgs.nixlore.dev>
References: <251060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251060#pullrequestreview-1592565140
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please use SRI hash for the fetcher (`hash = "...";` instead of `sha256 = "...";`), and we can also set `meta.mainProgram = "ssl-proxy";` here.

also, any reason to exclude darwin and windows? I see the original repo has support for those.
