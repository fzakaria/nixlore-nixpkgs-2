From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: 1.2.9 -> 1.3.1
Date: Sun, 26 Mar 2023 16:39:42 +0000
Message-ID: <222033.c1484152914@nixpkgs.nixlore.dev>
In-Reply-To: <222033@nixpkgs.nixlore.dev>
References: <222033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222033#issuecomment-1484152914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You provided hash of the downloaded patch.  The purpose of `fetchpatch` is in the fact that these dynamically generated patches tend to be unstable, so some normalization is done and hash is checked _after_ that.
