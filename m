From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Thu, 08 Jul 2021 22:04:40 +0000
Message-ID: <129432.c876775383@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-876775383
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some more testing, and apparently the current version of the `isgx` module we have is not supported by all platforms, namely, the Intel CPU in my tablet that does not support FLC. The version I had was using the latest unstable master version. I will add a commit to this PR that updates it to the unstable version.
