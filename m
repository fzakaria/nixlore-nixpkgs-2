From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 13 Aug 2023 09:39:34 +0000
Message-ID: <248547.r1575757050@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#pullrequestreview-1575757050
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you thrown this against upstream glibc already? Even though `ldd(1)` seems to have issues with that? Asking because every glibc patch causes an additional maintenance burden and I'd really like to know if there's a realistic chance of this ever getting upstreamed.
