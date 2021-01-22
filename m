From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 2.0.4 -> 2.0.5
Date: Fri, 22 Jan 2021 11:52:19 +0000
Message-ID: <110449.c765347530@nixpkgs.nixlore.dev>
In-Reply-To: <110449@nixpkgs.nixlore.dev>
References: <110449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110449#issuecomment-765347530
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It contains a security fix for [CVE-2021-3181](https://nvd.nist.gov/vuln/detail/CVE-2021-3181). We should probably backport this commit: https://gitlab.com/muttmua/mutt/-/commit/4a2becbdb4422aaffe3ce314991b9d670b7adf17i, but I would wait for the more information.
