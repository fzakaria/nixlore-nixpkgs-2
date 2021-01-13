From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Wed, 13 Jan 2021 20:52:48 +0000
Message-ID: <102225.c759732638@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-759732638
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I start to see programs hosted on sourcehut, so I think adding a fetcher will be helpful.

Just in case:
```
$ egrep -ir --include="*.nix" "url.*=.*sr.ht" nixpkgs/ | wc -l
29
```
