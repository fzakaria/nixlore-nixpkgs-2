From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure
Date: Mon, 24 Oct 2022 02:27:55 +0000
Message-ID: <197443.c1288325325@nixpkgs.nixlore.dev>
In-Reply-To: <197443@nixpkgs.nixlore.dev>
References: <197443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197443#issuecomment-1288325325
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably introduced in Go 1.19 because I didn't find significant changes on systemd side. We'd expect this kind of issues popping out in the near future.
