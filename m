From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: add patch for Python 3.10 support
Date: Sat, 19 Feb 2022 21:42:05 +0000
Message-ID: <155384.c1046108802@nixpkgs.nixlore.dev>
In-Reply-To: <155384@nixpkgs.nixlore.dev>
References: <155384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155384#issuecomment-1046108802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked before but now it fails with because `python3.10 -c "import distutils"` outputs ``<string>:1: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives``.

---

Fixing in another PR right now.
