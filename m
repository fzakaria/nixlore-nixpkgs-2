From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.msal: 1.22.0 -> 1.23.0
Date: Mon, 07 Aug 2023 17:54:05 +0000
Message-ID: <247706.r1565887582@nixpkgs.nixlore.dev>
In-Reply-To: <247706@nixpkgs.nixlore.dev>
References: <247706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247706#pullrequestreview-1565887582
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I ran nixpkgs-review locally on aarch64-darwin with only a few failures that look like they are either flaky (i.e. timing related tests) or darwin sandbox related. I couldn't post the results because I didn't want to wait for moto's time consuming test suite to finish.

This will also fix some failures on staging-next related to the cryptography bump (this version of msal increases the version cap), so looking forward to getting this merged.

Reviewed-by: tjni <tjni@users.noreply.github.com>
