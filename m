From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: add separate .dev output
Date: Mon, 11 Apr 2022 01:24:46 +0000
Message-ID: <167728.c1094449494@nixpkgs.nixlore.dev>
In-Reply-To: <167728@nixpkgs.nixlore.dev>
References: <167728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167728#issuecomment-1094449494
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The drawback is creating another output for only the propagated-build-inputs that will never be used in many cases.

Sure, and although that isn't the most elegant solution, are there really any downsides considering what we gain (and absent a more correct solution)? At least as a short-term fix for 22.05.
