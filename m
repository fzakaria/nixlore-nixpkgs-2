From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 28 Mar 2022 15:50:03 +0000
Message-ID: <134917.c1080820676@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-1080820676
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the only blocker is darwin, would it make sense to do like other stdenv packages such as gcc and have different versions on different platforms?

Would love to see this merged for linux and it has already taken a lot of effort to fix breakage on that platform. (Plus pretty sure there are unpatched security issues that are present on [2.35.1-2.37], with a classified high severity and currently unpatched)

- https://nvd.nist.gov/vuln/detail/CVE-2021-45078
- https://nvd.nist.gov/vuln/detail/CVE-2021-3549
- https://nvd.nist.gov/vuln/detail/CVE-2021-3530
