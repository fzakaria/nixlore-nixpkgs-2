From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 90: tor-0.4.2.6: 1 advisory [7.5]
Date: Wed, 29 Jul 2020 11:38:07 +0000
Message-ID: <94015.c665613609@nixpkgs.nixlore.dev>
In-Reply-To: <94015@nixpkgs.nixlore.dev>
References: <94015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94015#issuecomment-665613609
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the release notes for Tor 0.4.3.6:

"These releases fix TROVE-2020-001, a medium-severity denial of service vulnerability affecting all versions of Tor when compiled with the NSS encryption library. (This is not the default configuration.) Using this vulnerability, an attacker could cause an affected Tor instance to crash remotely. This issue is also tracked as CVE-2020- 15572. 

**Anybody running a version of Tor built with the NSS library should upgrade** 

to 0.3.5.11, 0.4.2.8, 0.4.3.6, or 0.4.4.2-alpha or later. 

**(If you are running a version of Tor built with OpenSSL, this bug does not affect your installation.)**"

See https://blog.torproject.org/new-release-tor-03511-0428-0436-security-fixes

I checked the Tor package and it doesn't have NSS as a dependency. It uses openssl.
