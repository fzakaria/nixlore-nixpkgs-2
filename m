From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humility: update libusb alias and vendor hash
Date: Sun, 06 Nov 2022 07:16:52 +0000
Message-ID: <199794.c1304735489@nixpkgs.nixlore.dev>
In-Reply-To: <199794@nixpkgs.nixlore.dev>
References: <199794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199794#issuecomment-1304735489
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a dependency on `libftdi`, which is failing to build on `master` on x86_64-darwin. I'm bisecting right now using a GitHub Actions runner, but it's slow going.
