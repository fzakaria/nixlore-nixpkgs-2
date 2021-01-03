From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 03 Jan 2021 22:23:50 +0000
Message-ID: <92708.r560729611@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#pullrequestreview-560729611
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`dev_internal` is fine. I think the issue is that it has to be a valid bash identifier for some nasty reasons.

It looks like CI is complaining about tabs (that you perhaps didn't add but were in a file you touched) but otherwise this looks good to me.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
