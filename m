From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sun, 14 Jun 2020 13:42:58 +0000
Message-ID: <90257.c643768448@nixpkgs.nixlore.dev>
In-Reply-To: <90257@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#issuecomment-643768448
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the backoff-retry mechanism at some point to work around that. Doesn't that work anymore?

not with the default value of `--proc` (and probably only when git repositories are already cached locally), I had to lower it and try a couple of times.
Or maybe it's because I already did a bunch of requests before doing a full run, or GitHub doesn't like my IP range, who knows

> As long as vim plugin updates are manual, I'd prefer to keep the friction as low as possible so that people will keep doing it.

Understandable. Should I close this PR?
