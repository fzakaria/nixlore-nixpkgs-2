From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: re-enable checkPhase
Date: Thu, 28 Apr 2022 18:42:42 +0000
Message-ID: <170770.c1112541570@nixpkgs.nixlore.dev>
In-Reply-To: <170770@nixpkgs.nixlore.dev>
References: <170770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170770#issuecomment-1112541570
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to take quite a while to run. Does it make sense to partially run them maybe?
```
checkPhase completed in 4 minutes 14 seconds
```
It's nice to have the tests enabled, but they now take at least 8 times as long as configuring and building libseccomp (which is < 30s).

I tested the build on x86_64 and that works fine.
