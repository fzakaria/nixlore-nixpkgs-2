From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Fri, 23 Sep 2022 10:29:38 +0000
Message-ID: <179474.c1256044730@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1256044730
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great to know why this is necessary for Nix.

This used to fix "Killed: 9" error while running the tests, but it seems this is not helping anymore. My guess is that code signing is somehow messing with the test binaries.
