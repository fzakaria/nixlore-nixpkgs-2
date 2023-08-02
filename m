From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: unstable-2022-10-03 -> 0.1.0
Date: Wed, 02 Aug 2023 20:27:46 +0000
Message-ID: <246779.c1662924639@nixpkgs.nixlore.dev>
In-Reply-To: <246779@nixpkgs.nixlore.dev>
References: <246779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246779#issuecomment-1662924639
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for your PR. I will review it later, but I can answer the question about the policy for package config files now:
- nixpkgs policy is to upstream an many patches as possible. Could you submit a PR to the affected packages to include a pkg-config file? I know it's not easy because it deals with build systems, and that upstreams are not always responsive, it would be nice to at least signal upstream that there is a need.
- the pkg-config files should be included in the affected packages, not only in bitwuzla.
