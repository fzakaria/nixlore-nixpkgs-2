From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: 2.0.0 -> 2.0.1
Date: Fri, 25 Feb 2022 20:31:57 +0000
Message-ID: <161751.c1051235635@nixpkgs.nixlore.dev>
In-Reply-To: <161751@nixpkgs.nixlore.dev>
References: <161751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161751#issuecomment-1051235635
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I'm missing `mainProgram = "qldb"` in my derivation causing the `passthru.tests.version` to fail. I guess I will make another PR to fix that.
