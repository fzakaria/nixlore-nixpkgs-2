From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quictls: 3.0.9-quic1 -> 3.0.10-quic1
Date: Sun, 06 Aug 2023 18:17:04 +0000
Message-ID: <247537.r1564186118@nixpkgs.nixlore.dev>
In-Reply-To: <247537@nixpkgs.nixlore.dev>
References: <247537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247537#pullrequestreview-1564186118
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes:
- [CVE-2023-3817](https://www.openssl.org/news/vulnerabilities.html#CVE-2023-3817) Fix excessive time spent checking DH q parameter value.
- [CVE-2023-3446](https://www.openssl.org/news/vulnerabilities.html#CVE-2023-3446) Fix DH_check() excessive time with over sized modulus.
- [CVE-2023-2975](https://www.openssl.org/news/vulnerabilities.html#CVE-2023-2975) Do not ignore empty associated data entries with AES-SIV.

Changelog: https://github.com/quictls/openssl/blob/openssl-3.0.10-quic1/CHANGES.md

Reviewed-by: marsam <marsam@users.noreply.github.com>
