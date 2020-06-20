From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: disable flaky test
Date: Sat, 20 Jun 2020 06:52:40 +0000
Message-ID: <91147.c646953619@nixpkgs.nixlore.dev>
In-Reply-To: <91147@nixpkgs.nixlore.dev>
References: <91147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91147#issuecomment-646953619
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the x86_64 ofborg output (doCheck is off on arm):

```
============================================================================
Testsuite summary for bluez 5.54
============================================================================
# TOTAL: 27
# PASS:  26
# SKIP:  1
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```

cc @timokau
