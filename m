From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure
Date: Tue, 25 Oct 2022 07:26:16 +0000
Message-ID: <197443.c1290110216@nixpkgs.nixlore.dev>
In-Reply-To: <197443@nixpkgs.nixlore.dev>
References: <197443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197443#issuecomment-1290110216
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Go programs crashed but some didn't. 

For example [shiori](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/shiori.nix) has `~@resources` set but still runs pretty fine. (However its tests
failed for unknown reasons.)
