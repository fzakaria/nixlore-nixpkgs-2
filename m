From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.watchdog 2.0.0 is broken on darwin
Date: Tue, 08 Jun 2021 22:18:49 +0000
Message-ID: <113777.c857215895@nixpkgs.nixlore.dev>
In-Reply-To: <113777@nixpkgs.nixlore.dev>
References: <113777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113777#issuecomment-857215895
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talking to @LnL7, this doesn't seem so simple. The 11 SDK is only available through the Aarch64 stdenv IIUC. So maybe this package doesn't need to be marked broken for Aarch64 Darwin, could someone using native Nix on an M1 mac confirm this?

Making it available on x86_64 properly would entail as much work as bumping the SDK to 10.13 does because we have as much as possible depend on the Apple source releases rather than the SDK. So I don't think this'd be an easy workaround.

@thefloweringash would be better able to judge how practical the idea is though.
