From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Sat, 14 May 2022 03:35:32 +0000
Message-ID: <101229.c1126628026@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1126628026
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also #144644, sometimes Go rolls its own toolchain so we don't need to worry about the version in stdenv at least for Go packaging purposes.

We got lucky with `go` for 1.17, despite what the upstream docs said we were mostly fine with it on the 10.12 SDK. Not so much with 1.18, we already have plenty of broken `go` packages.
