From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Mon, 09 May 2022 10:51:54 +0000
Message-ID: <153481.r965935049@nixpkgs.nixlore.dev>
In-Reply-To: <153481@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#pullrequestreview-965935049
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Aside from the above comments I'll mention that it is [very unfortunate a configuration file doesn't exist](https://github.com/xddxdd/bird-lg-go/issues/52). You have to mirror all the existing command line options which is overly verbose and can drift from upstream. If you're not familiar with https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md you might find some value out of reading it. If you like what you see it is worth pinging upstream on the linked upstream issue.
