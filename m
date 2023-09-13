From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl: init at 1.2.4
Date: Wed, 13 Sep 2023 23:45:56 +0000
Message-ID: <254888.c1718451451@nixpkgs.nixlore.dev>
In-Reply-To: <254888@nixpkgs.nixlore.dev>
References: <254888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254888#issuecomment-1718451451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think is better. I don't think we should have libraries in the bootstrap tools; only statically linked tools. For example, the fist thing we should build is libgcc/compiler-rt. This will work with my longterm goal of making the native and cross boostrapping match.
