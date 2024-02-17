From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 17 Feb 2024 00:04:08 +0000
Message-ID: <260745.r1886242308@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#pullrequestreview-1886242308
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd like to have this merged. I no longer think this breaks x86_64-darwin (bc of the timeouts), so I'd rather let hydra test this (in master). As pointed out above, the aarch64-darwin is unrelated and should get fixed by the end of the staging cycle

I'll wait for objections until Monday (and for the nit comments above to be resolved)

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
