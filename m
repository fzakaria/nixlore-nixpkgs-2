From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.1.0 -> 4.2.1
Date: Thu, 09 Sep 2021 00:16:44 +0000
Message-ID: <136004.c915659053@nixpkgs.nixlore.dev>
In-Reply-To: <136004@nixpkgs.nixlore.dev>
References: <136004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136004#issuecomment-915659053
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's not a regression, `4.1.0` doesn't build at all on m1, so `4.2.1` is better even if the examples don't build, because the main package builds fine at least, and we can skip building the examples on m1.
