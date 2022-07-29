From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.2.0 -> 15.2.1
Date: Fri, 29 Jul 2022 10:38:23 +0000
Message-ID: <183282.c1199128219@nixpkgs.nixlore.dev>
In-Reply-To: <183282@nixpkgs.nixlore.dev>
References: <183282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183282#issuecomment-1199128219
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because it pulls the old hash from the cache. Try putting a wrong hash and rebuild, nix will complain and give you the right one. Same for the vendorSha256.
