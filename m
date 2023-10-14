From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.evaluate: 0.4.0 -> 0.4.1
Date: Sat, 14 Oct 2023 02:56:39 +0000
Message-ID: <260981.r1677692390@nixpkgs.nixlore.dev>
In-Reply-To: <260981@nixpkgs.nixlore.dev>
References: <260981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260981#pullrequestreview-1677692390
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me.  Unsure what is causing the `openllm` breakage as it requires building CUDA, but it also doesn't depend directly on `evaluate` so quite possibly unrelated.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
