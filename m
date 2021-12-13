From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.14 -> 3.3.15
Date: Mon, 13 Dec 2021 14:53:41 +0000
Message-ID: <150511.c992559155@nixpkgs.nixlore.dev>
In-Reply-To: <150511@nixpkgs.nixlore.dev>
References: <150511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150511#issuecomment-992559155
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the plugins that are not maintained under the `graylog-labs` organization and none of them uses log4j.

For the plugins managed under the `graylog-labs` org, it looks fine after a quick search https://sourcegraph.com/search?q=context:global+repo:%5Egithub%5C.com/graylog-labs/.*+.log4j&patternType=literal

It should be fine, none of the plugins look impacted by the issue.
