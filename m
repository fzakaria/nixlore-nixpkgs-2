From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.tools.synadm: 0.41.2 -> 0.41.3
Date: Wed, 14 Jun 2023 17:30:18 +0000
Message-ID: <237796.c1591710530@nixpkgs.nixlore.dev>
In-Reply-To: <237796@nixpkgs.nixlore.dev>
References: <237796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237796#issuecomment-1591710530
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid you somehow managed to include `test-driver: respect timeout in wait_until_fails` from #237475 (with different hash, which triggered the codeowner review request).

Please remove that commit again.
See https://github.com/NixOS/nixpkgs/blob/0138c0f6edc6cc5cdc2f3894a1adc3e0ace4ce1a/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging for some help.

I'll mark your PR as draft for now, so if something goes wrong, it won't spam review requests.

Edit: `matrix-synapse.tools.synadm:` instead of `synadm:` is technically more correct. My bad.
