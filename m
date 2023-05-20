From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Sat, 20 May 2023 14:51:01 +0000
Message-ID: <208317.c1555928794@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1555928794
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommending we close this PR. I'd still like to separate the catboost library and python package into separate derivations so we can build the other catboost APIs (R, CLI, spark, etc...). I had a go at the 1.2 release, but the build is a little finicky and has many options. @PlushBeaver
