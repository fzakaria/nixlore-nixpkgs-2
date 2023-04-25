From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: broaden platforms
Date: Tue, 25 Apr 2023 01:45:10 +0000
Message-ID: <227987.c1521039865@nixpkgs.nixlore.dev>
In-Reply-To: <227987@nixpkgs.nixlore.dev>
References: <227987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227987#issuecomment-1521039865
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably doesn't hurt to just have `platforms.all` instead

It does hurt.  If I'm using a platform Rust doesn't support, it's a much nicer user experience to know that at eval time rather than potentially well into a build.  (Remember that these platforms won't have a binary cache, so it might take a lot of dep building before even starting to build rustc.)
