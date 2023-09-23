From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sat, 23 Sep 2023 21:39:59 +0000
Message-ID: <256761.c1732414985@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1732414985
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Renamed `goPlatform` attribute/argument to `go` for lib.systems.elaborate/localSystem/crossSystem.
- Added `goPlatform` top-level attribute to avoid implementing platform-to-Go-env mapping logic in `lib.systems`. This also potentially allows adding checks and other special cases based on the Go version being used.
