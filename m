From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoSubmodule with runVend gets stuck in a loop and eats all my disk space when trying to package Filecoin
Date: Sat, 29 Jan 2022 04:40:05 +0000
Message-ID: <104691.c1024832579@nixpkgs.nixlore.dev>
In-Reply-To: <104691@nixpkgs.nixlore.dev>
References: <104691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104691#issuecomment-1024832579
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've replaced `runVend` with `proxyVendor` which shouldn't have the same problem as it only uses `go` itself instead of another tool.
