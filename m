From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.20.1 -> 0.20.3
Date: Thu, 25 Nov 2021 15:00:21 +0000
Message-ID: <147368.c979283197@nixpkgs.nixlore.dev>
In-Reply-To: <147368@nixpkgs.nixlore.dev>
References: <147368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147368#issuecomment-979283197
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I noticed that the `meta.homepage` attribute points to a different [GitHub repo](https://github.com/jcgregorio/httplib2/releases) than where the [source](https://github.com/httplib2/httplib2) is pulled from. The latter repo seems to be unmaintained. Could you update the `homepage` attribute? Doesn't matter for the mergeability of this PR though.
