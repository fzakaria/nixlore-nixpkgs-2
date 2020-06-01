From: "betawaffle" <betawaffle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: vendoring doesn't copy C sources
Date: Mon, 01 Jun 2020 11:23:29 +0000
Message-ID: <89128.c636798376@nixpkgs.nixlore.dev>
In-Reply-To: <89128@nixpkgs.nixlore.dev>
References: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128#issuecomment-636798376
X-GitHub-Login: betawaffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out a workaround, so this isn't causing a problem for me anymore. Also, I think I agree that this isn't really reasonable to fix, though it's disturbing that it works in the non-vendored case, but not in the vendored case.
