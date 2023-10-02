From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.9.4 -> 1.10.1
Date: Mon, 02 Oct 2023 19:15:58 +0000
Message-ID: <257145.c1743613460@nixpkgs.nixlore.dev>
In-Reply-To: <257145@nixpkgs.nixlore.dev>
References: <257145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257145#issuecomment-1743613460
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nadir-yttrium There is an override in `all-packages.nix` that set the jdk version to 20 and enables JavaFX.

I think with your invocation you bypass this and this causes the error.

Is there a reason you are not bulding it with `nix-build -A cryptomator` ?
