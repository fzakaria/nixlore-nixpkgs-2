From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Sat, 18 Mar 2023 12:00:18 +0000
Message-ID: <215584.c1474828782@nixpkgs.nixlore.dev>
In-Reply-To: <215584@nixpkgs.nixlore.dev>
References: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584#issuecomment-1474828782
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what timeout failures look like: (`--timeout-multiplier 0.1`):
```
Summary of Failures:

 9/24 libsecret:libsecret / test-service          TIMEOUT        3.01s   killed by signal 15 SIGTERM
12/24 libsecret:libsecret / test-methods          TIMEOUT        3.01s   killed by signal 15 SIGTERM
24/24 libsecret:libsecret / test-collection       TIMEOUT        3.01s   killed by signal 15 SIGTERM
```
