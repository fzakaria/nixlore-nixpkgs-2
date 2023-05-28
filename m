From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.19.0 -> 1.19.1
Date: Sun, 28 May 2023 23:13:35 +0000
Message-ID: <234675.r1448484473@nixpkgs.nixlore.dev>
In-Reply-To: <234675@nixpkgs.nixlore.dev>
References: <234675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234675#pullrequestreview-1448484473
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Addresses
> - CVE-2023-32067. High. 0-byte UDP payload causes Denial of Service
> - CVE-2023-31147. Moderate. Insufficient randomness in generation of DNS query IDs
> - CVE-2023-31130. Moderate. Buffer Underwrite in ares_inet_net_pton()
> - CVE-2023-31124. Low. AutoTools does not set CARES_RANDOM_FILE during cross compilation
https://github.com/c-ares/c-ares/releases/tag/cares-1_19_1

Reviewed-by: marsam <marsam@users.noreply.github.com>
