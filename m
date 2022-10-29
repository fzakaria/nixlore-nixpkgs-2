From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: general improvements
Date: Sat, 29 Oct 2022 22:12:36 +0000
Message-ID: <198503.c1295999556@nixpkgs.nixlore.dev>
In-Reply-To: <198503@nixpkgs.nixlore.dev>
References: <198503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198503#issuecomment-1295999556
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So heads-up for the situation in `aarch64-linux`: it builds fine, however it does seem slightly flaky. I got a build fail even on `x86_64-linux`, so it doesn't seem something exclusively for `aarch64-linux`, however it seems easier to trigger the flakiness there.
