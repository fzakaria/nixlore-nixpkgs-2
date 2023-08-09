From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 18:04:03 +0000
Message-ID: <246447.c1671900287@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1671900287
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module should continue to Just Work™ using `enable = true`.

~~Just to be extra clear, this does not currently work on unstable and hasn't for a few months. This is due to the package-level runtime checks for the required setting added by upstream earlier this year. So this is a request for an improvement to the status quo on unstable, not an issue with this PR specifically.~~

~~Your call as to whether it's appropriate to block this merge on that improvement.~~

Written under the influence of stale sha256. Mea culpa. See below.
