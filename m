From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-manager: deprecate phases
Date: Wed, 21 Jul 2021 09:31:12 +0000
Message-ID: <130799.c884041021@nixpkgs.nixlore.dev>
In-Reply-To: <130799@nixpkgs.nixlore.dev>
References: <130799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130799#issuecomment-884041021
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a bit worried that if we introduce the `checkupPhase` and never run the binary, that we miss if the binary is stripped the wrong way. e.g. this is a Turbopascal binary, I don’t know if our default `checkupPhase` works for those.
