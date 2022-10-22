From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: Remove not compliant options
Date: Sat, 22 Oct 2022 15:06:31 +0000
Message-ID: <189703.c1287821077@nixpkgs.nixlore.dev>
In-Reply-To: <189703@nixpkgs.nixlore.dev>
References: <189703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189703#issuecomment-1287821077
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this PR breaks evaluation :(

Seems https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-lib.nix#L217 cannot handle services without `aliases` etc. attributes?
