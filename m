From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 17:45:15 +0000
Message-ID: <259636.c1760084387@nixpkgs.nixlore.dev>
In-Reply-To: <259636@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#issuecomment-1760084387
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome @mjm! Does this automatically update when rebuilding locally? I was going to add a package version override so something like:

```
(beeper.override {version = "3.79.17";})
```
Would be possible for users.

But is that even necessary now with this fix?
