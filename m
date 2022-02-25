From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 25 Feb 2022 16:32:05 +0000
Message-ID: <159187.c1051005649@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1051005649
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn it. Anyway this breaks the test with

```
The haystack that will cause the following exception is:
---
activating the configuration...
setting up /etc...
setting up tmpfiles
restarting the following units: test.service
the following new units were started: logrotate.service
---
Test "unit file parser" failed with error: "Unexpected string 'the following new units were started:' was found"
```
