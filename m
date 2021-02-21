From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: firefox-78.7.1esr: 64 advisories [9.8]
Date: Sun, 21 Feb 2021 13:43:08 +0000
Message-ID: <113435.c782860337@nixpkgs.nixlore.dev>
In-Reply-To: <113435@nixpkgs.nixlore.dev>
References: <113435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113435#issuecomment-782860337
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fair number of these have separate matching for ESR, e.g. CVE-2020-15683:
```
cpe:2.3:a:mozilla:firefox_esr:*:*:*:*:*:*:*:*
```

A whole lot more are Android only. Not sure about the ones that only list `firefox` and not `firefox_esr` as affected, but it seems the majority if not all are false positives.
