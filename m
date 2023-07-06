From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNOME staging updates 2023-07-05
Date: Thu, 06 Jul 2023 01:09:56 +0000
Message-ID: <241751.c1622766803@nixpkgs.nixlore.dev>
In-Reply-To: <241751@nixpkgs.nixlore.dev>
References: <241751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241751#issuecomment-1622766803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-networking tests were already failing before:

```
SUMMARY: total=5; passed=3; skipped=0; failed=2; user=0.3s; system=0.1s; maxrss=38112
FAIL: glib-networking/certificate-gnutls.test (Child process killed by signal 6)
FAIL: glib-networking/connection-gnutls.test (Child process killed by signal 6)
```

Other CI failures look staging specific.
