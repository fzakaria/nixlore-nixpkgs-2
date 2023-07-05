From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Use response-expanded params in pie test
Date: Wed, 05 Jul 2023 18:45:27 +0000
Message-ID: <239331.c1622289237@nixpkgs.nixlore.dev>
In-Reply-To: <239331@nixpkgs.nixlore.dev>
References: <239331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239331#issuecomment-1622289237
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `HARDENING: disabled flags: pie` in those logs, suggesting the hardening flag itself is turned off for those tests. In case my previously provided context was unclear, this fixes the pie hardening when using LLD in the case that `-shared` or `-static` is specified.
