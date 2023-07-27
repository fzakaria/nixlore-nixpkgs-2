From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Thu, 27 Jul 2023 09:52:50 +0000
Message-ID: <243867.r1549461868@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#pullrequestreview-1549461868
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The upgrade makes the package simpler 👍
`deps.patch` fixes the build on mac os aarch64. Can be deleted after the next release.
I was able to confirm, that `deps.patch` got created executing:
```sh
go get -u github.com/shirou/gopsutil/v3
go mod tidy
```
I was able to generate the exact same patch file.

Thank you for your help!

Reviewed-by: MayNiklas <MayNiklas@users.noreply.github.com>
