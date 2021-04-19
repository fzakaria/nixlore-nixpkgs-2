From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backport oauth2_proxy: 6.0.0 -> 7.0.1 [security]
Date: Mon, 19 Apr 2021 12:39:02 +0000
Message-ID: <119795.c822434011@nixpkgs.nixlore.dev>
In-Reply-To: <119795@nixpkgs.nixlore.dev>
References: <119795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119795#issuecomment-822434011
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1.1 would be vulnerable to [CVE-2021-21291](https://nvd.nist.gov/vuln/detail/CVE-2021-21291). Maybe it's possible to backport https://github.com/oauth2-proxy/oauth2-proxy/commit/780ae4f3c99b579cb2ea9845121caebb6192f725 ?
