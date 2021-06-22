From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Tue, 22 Jun 2021 18:46:34 +0000
Message-ID: <127389.c866243018@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-866243018
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running this PR now with bump to plasma 5.22.1. So far, an issue I'm seeing is that neither the new System Monitor, nor the previous monitoring widgets I had, can show any meters for CPU, memory, etc... It seems they still depend on maybe some kind of `libksysguard` which apparently was provided by the old `ksysguard` package (at build/runtime?), and since it got completely removed, those remain blank on the current state of this PR.
