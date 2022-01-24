From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Mon, 24 Jan 2022 13:52:54 +0000
Message-ID: <127902.c1020123402@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1020123402
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work with Apple clang perhaps? Something worth trying.

The sandbox is not enforced on macOS, so you could just set CC to `/usr/bin/cc` etc.
