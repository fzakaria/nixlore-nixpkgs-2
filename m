From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 14:16:43 +0000
Message-ID: <119172.c821998589@nixpkgs.nixlore.dev>
In-Reply-To: <119172@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#issuecomment-821998589
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refined the dependencies a bit.

i initially included flex as a build dependency, but I removed it because it seems that it wasn't necessary after all upon careful inspection of the build scripts. The upstream README indicates that flex is needed for optional features, but no code actually seems to depend on it after https://github.com/apache/trafficserver/pull/5617.
