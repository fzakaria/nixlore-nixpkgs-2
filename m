From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Thu, 14 Sep 2023 05:12:03 +0000
Message-ID: <180771.c1718774185@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1718774185
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So do you know why making `LibsystemCross` an alias for `Libsystem` works fine on `aarch64-darwin` (which uses `apple-sdk-11.0`) but causes an infinite recursion on `x86_64-darwin` (which gets `Libsystem` from `apple-source-releases`)? Also, is there a better way to debug infinite recursion than `--show-trace`, which doesn't seem to want to show the actual cause of the recursion?
