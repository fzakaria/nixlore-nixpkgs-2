From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix warnings during tests
Date: Sat, 30 Oct 2021 13:55:17 +0000
Message-ID: <143833.c955238061@nixpkgs.nixlore.dev>
In-Reply-To: <143833@nixpkgs.nixlore.dev>
References: <143833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143833#issuecomment-955238061
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why kitty is trying to access the home directory when running the tests. I will submit a PR upstream.
