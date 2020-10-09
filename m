From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: drop from all-packages, add to aliases
Date: Fri, 09 Oct 2020 17:17:41 +0000
Message-ID: <100089.c706303145@nixpkgs.nixlore.dev>
In-Reply-To: <100089@nixpkgs.nixlore.dev>
References: <100089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100089#issuecomment-706303145
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 @worldofpeace This PR causes eval errors for all PRs now, due to ofborg's "no aliases check". It's the 2nd ofborg eval causing commit this day! (https://github.com/NixOS/nixpkgs/commit/cd1b59476793278191c37572c8081b856512eec4)

To do this change properly, you should iterate over all usages of spidermonkey and remove any usage of the alias.
