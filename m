From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki,promtail: 2.8.3 -> 2.8.4
Date: Sun, 13 Aug 2023 08:45:51 +0000
Message-ID: <248715.r1575738184@nixpkgs.nixlore.dev>
In-Reply-To: <248715@nixpkgs.nixlore.dev>
References: <248715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248715#pullrequestreview-1575738184
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good. I'm going to drop the security label (and there is no need for a backport either), none of the issues affect the loki/promtail built from nixpkgs. All the listed CVEs are about OpenSSL (which is correctly patched in nixpkgs :) ) that is present in their Docker images. You can confirm there is no actual code changes in Loki/Promtail by looking at the diff between the 2.8.3 and the 2.8.4: https://github.com/grafana/loki/compare/v2.8.3...v2.8.4

Result of `nixpkgs-review pr 248715` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- grafana-loki
- promtail

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
