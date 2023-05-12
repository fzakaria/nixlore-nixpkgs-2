From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Fri, 12 May 2023 00:02:53 +0000
Message-ID: <230746.c1544911174@nixpkgs.nixlore.dev>
In-Reply-To: <230746@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#issuecomment-1544911174
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @uri-canva. I dug into the failures, added a flag to skip the test on darwin, injected journalctl into the tests on Linux and exposed an argument to optionally bake-in journalctl that's set to `false` by default per @06kellyjac's feedback. Let me know if c151963 looks good.
