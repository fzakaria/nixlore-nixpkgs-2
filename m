From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3: 21.12 -> 23.4
Date: Thu, 10 Aug 2023 07:17:37 +0000
Message-ID: <244539.c1672688485@nixpkgs.nixlore.dev>
In-Reply-To: <244539@nixpkgs.nixlore.dev>
References: <244539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244539#issuecomment-1672688485
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/pull/248306. Adding abseil-cpp to propagatedBuildInputs was indeed needed. I don't have the ability to test this on Linux; I could only test it on aarch64-darwin since I had already built all of the stuff on staging.
