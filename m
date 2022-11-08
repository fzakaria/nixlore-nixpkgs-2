From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Crossfixes
Date: Tue, 08 Nov 2022 13:29:13 +0000
Message-ID: <200078.c1307224690@nixpkgs.nixlore.dev>
In-Reply-To: <200078@nixpkgs.nixlore.dev>
References: <200078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200078#issuecomment-1307224690
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you meant to say it is **not** caused by this PR – I see the following on nixos-unstable:

```
SUMMARY: total=6; passed=4; skipped=0; failed=2; user=0.3s; system=0.2s; maxrss=41252
FAIL: glib-networking/connection-gnutls.test (Child process killed by signal 6)
FAIL: glib-networking/certificate-gnutls.test (Child process killed by signal 6)
```
