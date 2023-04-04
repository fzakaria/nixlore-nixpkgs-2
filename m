From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Tue, 04 Apr 2023 22:04:09 +0000
Message-ID: <224701.c1496660866@nixpkgs.nixlore.dev>
In-Reply-To: <224701@nixpkgs.nixlore.dev>
References: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701#issuecomment-1496660866
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's pull in `golang team`:

`map (x: "@${x.github}") lib.teams.golang.members` expands to: @c00w @kalbasit @Mic92 @zowoq @qbit
