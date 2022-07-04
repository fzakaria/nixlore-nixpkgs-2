From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Mon, 04 Jul 2022 15:17:02 +0000
Message-ID: <177735.c1173930050@nixpkgs.nixlore.dev>
In-Reply-To: <177735@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#issuecomment-1173930050
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extensive tests for the `baserow` package are running now:
```
= 9 failed, 83 passed, 20 skipped, 38 warnings, 1412 errors in 605.47s (0:10:05) =
```
Many fail because they require a running postgres database instance. I guess this is something which we cannot handle in checkPhase?
