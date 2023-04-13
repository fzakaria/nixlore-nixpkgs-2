From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.1.1 -> 4.0.0
Date: Thu, 13 Apr 2023 05:10:09 +0000
Message-ID: <225098.r1382637705@nixpkgs.nixlore.dev>
In-Reply-To: <225098@nixpkgs.nixlore.dev>
References: <225098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225098#pullrequestreview-1382637705
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of `bcftools` seems to cause the `test_refine_one` to hang.
In my diff, all tests pass correctly.
