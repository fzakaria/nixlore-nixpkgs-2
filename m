From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.6.17 -> 0.6.18
Date: Sun, 19 Dec 2021 03:23:19 +0000
Message-ID: <150343.c997322728@nixpkgs.nixlore.dev>
In-Reply-To: <150343@nixpkgs.nixlore.dev>
References: <150343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150343#issuecomment-997322728
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ofborg timeouts are due to mass rebuilds on staging. Cherry-picked back to master and built nix on x86_64-darwin, and the upstream changes are pretty minor, so I think this is good to go.
