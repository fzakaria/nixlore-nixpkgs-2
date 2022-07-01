From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: 2.72.0 -> 2.72.1
Date: Fri, 01 Jul 2022 13:12:28 +0000
Message-ID: <179667.c1172334261@nixpkgs.nixlore.dev>
In-Reply-To: <179667@nixpkgs.nixlore.dev>
References: <179667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179667#issuecomment-1172334261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib-networking.tests` not a regression:

```
SUMMARY: total=6; passed=4; skipped=0; failed=2; user=0.2s; system=0.1s; maxrss=39276
FAIL: glib-networking/connection-gnutls.test (Child process killed by signal 6)
FAIL: glib-networking/certificate-gnutls.test (Child process killed by signal 6)
```
