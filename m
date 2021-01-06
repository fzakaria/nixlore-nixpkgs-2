From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spamassassin: 3.4.3 -> 3.4.4
Date: Wed, 06 Jan 2021 10:17:08 +0000
Message-ID: <108559.r562514582@nixpkgs.nixlore.dev>
In-Reply-To: <108559@nixpkgs.nixlore.dev>
References: <108559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108559#pullrequestreview-562514582
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I couldn't test it as I've no setup using it and we are lacking a nixos test.

I'd appreciate if we could add references to the two CVEs fixed in the release:

```
2020-01-28: Apache SpamAssassin 3.4.4 has been released! Apache SpamAssassin 3.4.4 is primarily a security release. In this release, there are bug fixes for two CVEs:

CVE-2020-1931 for Nefarious rule configuration (.cf) files can be configured to run system commands with warnings.
CVE-2020-1930 for Nefarious rule configuration (.cf) files can be configured to run system commands with sa-compile.`
```

(might be worth backporting to 20.09 as well)
