From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Mon, 14 Sep 2020 19:30:26 +0000
Message-ID: <97613.c692266263@nixpkgs.nixlore.dev>
In-Reply-To: <97613@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#issuecomment-692266263
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like build is failing on ``aarch64`` due to floating point issues. Trying to get failure log. I think it's probably down to floating point errors in the br1029[a,b] tests: https://github.com/steveicarus/ivtest/commit/8ef8d1c42baf0366c7d59fe30660bffcfdf42984#diff-c4613803e21f6123e3fc555f27a80c13
