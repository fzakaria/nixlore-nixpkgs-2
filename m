From: "yangm2" <yangm2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.100 -> 4.108
Date: Sat, 16 Jan 2021 03:46:29 +0000
Message-ID: <109249.c761328322@nixpkgs.nixlore.dev>
In-Reply-To: <109249@nixpkgs.nixlore.dev>
References: <109249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109249#issuecomment-761328322
X-GitHub-Login: yangm2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most interesting part is that `flexfix` and `vlcovgen` have both existed for a while, so it's unclear why they've become problematic now. Who knows!

These were only failing when I tried to set `doCheck` to `true` ... so with your fix, should `doCheck` be enabled?  With the complexity of a (System)Verilog compiler/simulator, I think it would be good to have the basic install checks enabled.
