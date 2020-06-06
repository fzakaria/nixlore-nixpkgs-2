From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sat, 06 Jun 2020 21:17:00 +0000
Message-ID: <89674.c640119291@nixpkgs.nixlore.dev>
In-Reply-To: <89674@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#issuecomment-640119291
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha I tried adding `--force` to the configure options when building under Darwin, but unfortunately the configure script still stopped when it couldn’t find xcodebuild.
