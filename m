From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Mon, 14 Sep 2020 19:58:22 +0000
Message-ID: <97613.c692280197@nixpkgs.nixlore.dev>
In-Reply-To: <97613@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#issuecomment-692280197
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on OfBorg due to OfBorg not evaluating due to not having #97807. Once OfBorg has that, I can track down the ``aarch64`` build failure b/c I don't have a system to test that on.
