From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tachyon: disable threading on aarch64 to avoid sage test hangs
Date: Mon, 29 Mar 2021 19:23:42 +0000
Message-ID: <117465.r623564933@nixpkgs.nixlore.dev>
In-Reply-To: <117465@nixpkgs.nixlore.dev>
References: <117465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117465#pullrequestreview-623564933
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to bisect the issue, but I already got test timeouts on aarch64 right after the sage 9.2 update (#105615). The aarch64 support of sage on nix was never exactly first class, so this might go back even further.

Thank you for tracking it down. I left a comment requesting some "breadcrumbs" for future adventurers. After that this PR should be good to go.
