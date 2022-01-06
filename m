From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: "bare" driver crashes when $out env var is not a writable directory
Date: Thu, 06 Jan 2022 21:28:23 +0000
Message-ID: <153766.c1006947640@nixpkgs.nixlore.dev>
In-Reply-To: <153766@nixpkgs.nixlore.dev>
References: <153766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153766#issuecomment-1006947640
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be because nix-shell sets `$out` which is implicitly picked up by the driver...
