From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Sat, 10 Dec 2022 20:38:33 +0000
Message-ID: <204148.c1345380129@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1345380129
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok as a separate file if you like. The issue with using `callPackage` is overridden derivatives of the main `proj` package will still be using the main `proj` package in their `my_overridden_proj.tests` which could be misleading.

The manual looks like it hasn't been updated following the addition of `finalPackage`.
