From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Tue, 26 Sep 2023 19:38:39 +0000
Message-ID: <257470.c1736175117@nixpkgs.nixlore.dev>
In-Reply-To: <257470@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#issuecomment-1736175117
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapped patch with upstream PR. This PR also removes `libyajl_s.a` from the default lib output. 

Also enabled the `test` target. There is also a `test-api` target but that relies on a specific folder structure and does not work.
