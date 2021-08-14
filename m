From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] folly: 2021.01.25.00 -> 2021.08.02.00
Date: Sat, 14 Aug 2021 17:28:12 +0000
Message-ID: <134062.c898933976@nixpkgs.nixlore.dev>
In-Reply-To: <134062@nixpkgs.nixlore.dev>
References: <134062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134062#issuecomment-898933976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a shame because folly doesn't really make any attempt at api-stability, but https://nvd.nist.gov/vuln/detail/CVE-2021-24036 exists and although the patch is identified and not huge, the file in question has received a significant amount of attention since 2021.01.25.00 and I wouldn't be confident we were catching all cases.
