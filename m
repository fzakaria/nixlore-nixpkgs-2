From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sat, 08 Oct 2022 03:54:58 +0000
Message-ID: <194634.c1272217159@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272217159
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now, the `llvmPackages_15` set seems to build fully on `x86_64-linux`, `x86-64-darwin`, `aarch64-linux`, and `aarch64-darwin`.

Getting `lit` to discover `psutil` so it doesn't skip tests is the last item on my TODO list for this PR but given that this isn't a regression, this probably isn't worth blocking merging this PR over.

I'm marking this PR as ready to review and I'll take a look at `psutil` (and spin off the mechanical monorepo source changes) tomorrow.
