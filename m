From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vips: 8.13.3 -> 8.14.1
Date: Tue, 07 Feb 2023 11:05:44 +0000
Message-ID: <215074.r1286882715@nixpkgs.nixlore.dev>
In-Reply-To: <215074@nixpkgs.nixlore.dev>
References: <215074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215074#pullrequestreview-1286882715
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am assuming tests are not passing on darwin without `__darwinAllowLocalNetworking = true;`? assuming it is required, I do not oppose it, but I have not tested it with and without myself.

also, are we sure that the imaginary change should not be a separate pr?

Reviewed-by: urandom2 <urandom2@users.noreply.github.com>
