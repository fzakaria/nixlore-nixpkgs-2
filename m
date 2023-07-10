From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: 3.3.1 -> 3.4.1
Date: Mon, 10 Jul 2023 09:08:35 +0000
Message-ID: <241671.c1628550955@nixpkgs.nixlore.dev>
In-Reply-To: <241671@nixpkgs.nixlore.dev>
References: <241671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241671#issuecomment-1628550955
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be an issue with hardware impurities. I think the most sensible thing to do here is to disable the test on `rng-tools`.
