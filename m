From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Tue, 08 Sep 2020 06:46:30 +0000
Message-ID: <93431.c688654918@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-688654918
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issues with default package:

The default `pulse` package is now set to `pulseaudioFull` automatically
if `services.jack.jackd.enable` is set.
