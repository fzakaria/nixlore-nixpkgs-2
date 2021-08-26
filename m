From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: added support for aarch64-darwin and added script to help fetch latest plugins version
Date: Thu, 26 Aug 2021 05:31:26 +0000
Message-ID: <134624.c906107505@nixpkgs.nixlore.dev>
In-Reply-To: <134624@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624#issuecomment-906107505
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you clean up the commits? The package name is technically `pulumi-bin`, get rid of "tabs vs spaces" and "make script executable", then you can add a commit for `pulumi-bin: 3.10.0 -> 3.11.0`. At least that would be my guess.

After that this looks good to me, although I have no way of testing `aarch64-darwin`.
