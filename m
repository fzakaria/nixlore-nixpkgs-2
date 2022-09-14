From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: 10.3.1 -> 10.8.0
Date: Wed, 14 Sep 2022 23:22:12 +0000
Message-ID: <191199.c1247396602@nixpkgs.nixlore.dev>
In-Reply-To: <191199@nixpkgs.nixlore.dev>
References: <191199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191199#issuecomment-1247396602
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj disagree. We should stick to upstream naming conventions for binaries (even if they're weird) and not disseminate unusual aliases which only work in nixpkgs. mainProgram only is the correct approach here.

I imagine the reason upstream is using uppercase is Windows (case insensitive). (Bad habits die hard.)

Uppercase for application name is problematic. For example:

It does not list in auto-complete when typing in lower case. And no one knows to type in upper case when looking up something. It is like the application does not exist. Until the person understand that it is in uppercase. (and there goes some wasted time)

Try it:
`nix-shell -p cypress`
Then: type: `cy` [TAB]

Notice package name is in lowercase. Why would the application name be in upper case?

I expect auto completion to work when I type in lowercase. Having to guess an application name is in uppercase is an anomaly.
It can and should be avoided.
