From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: solution-level --output option no longer valid for build-related commands
Date: Mon, 13 Mar 2023 15:00:49 +0000
Message-ID: <220985.c1466315564@nixpkgs.nixlore.dev>
In-Reply-To: <220985@nixpkgs.nixlore.dev>
References: <220985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220985#issuecomment-1466315564
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal reproducer would be useful.

`--output` was broken in SDK 7.0.200, but that change was quickly reverted in 7.0.201, so everything should still work.
