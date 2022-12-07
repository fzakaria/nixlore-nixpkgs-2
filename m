From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjfx11: 11.0.3+1 -> 11.0.11+1, openjdk{11,12,13,14}: enableJavaFX by default
Date: Wed, 07 Dec 2022 00:50:56 +0000
Message-ID: <204852.c1340222496@nixpkgs.nixlore.dev>
In-Reply-To: <204852@nixpkgs.nixlore.dev>
References: <204852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204852#issuecomment-1340222496
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be 2019-04-13 (11.0.3+1) → 2021-01-27 (11.0.11+1)

Log: https://hg.openjdk.java.net/openjfx/11-dev/rt

-----

https://openjdk.org/groups/vulnerability/advisories/

Particularly this merge request should help with the following advisories:

- https://openjdk.org/groups/vulnerability/advisories/2020-04-14
- https://openjdk.org/groups/vulnerability/advisories/2020-07-14

Potentially not patched:

- https://openjdk.org/groups/vulnerability/advisories/2021-10-19 ([CVE-2021-3517](https://nvd.nist.gov/vuln/detail/CVE-2021-3517) and [CVE-2021-3522](https://nvd.nist.gov/vuln/detail/CVE-2021-3522))
