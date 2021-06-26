From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-flash: 0.10.1 -> 0.11.0
Date: Sat, 26 Jun 2021 04:37:15 +0000
Message-ID: <127985.c868946552@nixpkgs.nixlore.dev>
In-Reply-To: <127985@nixpkgs.nixlore.dev>
References: <127985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127985#issuecomment-868946552
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the following error
```
 note: ld: framework not found AppKit
```

it's just a matter of adding AppKit to the list of darwin dependencies.
I don't have time to make a PR at the moment as I'm  working intensively on something else, but I can test if anybody has time to work on this.
