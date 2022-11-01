From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: add aarch64-darwin to platforms list
Date: Tue, 01 Nov 2022 14:40:05 +0000
Message-ID: <198827.c1298607667@nixpkgs.nixlore.dev>
In-Reply-To: <198827@nixpkgs.nixlore.dev>
References: <198827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198827#issuecomment-1298607667
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it’s not actually providing an aarch64-darwin binary, I don’t think the derivation should advertise support for that platform. One can pass `--system x86_64-darwin` to Nix to run the x86_64-darwin version instead. There’s also #161657, which will provide x86_64-darwin packages for use with Rosetta 2 on aarch64-darwin.
