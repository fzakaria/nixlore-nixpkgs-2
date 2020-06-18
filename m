From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: sympa-6.2.54: 2 advisories [7.8]
Date: Thu, 18 Jun 2020 13:16:37 +0000
Message-ID: <90995.c646010281@nixpkgs.nixlore.dev>
In-Reply-To: <90995@nixpkgs.nixlore.dev>
References: <90995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90995#issuecomment-646010281
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* CVE-2020-10936 fixed in #89801 (was probably a false positive since we don't have any setuid wrappers)
* CVE-2018-1000671 appears to be [fixed in 6.2.38](https://github.com/sympa-community/sympa/pull/411/commits/03314a9baf7f7903283253829877afd0ae50e325) and therefore should not affect us
