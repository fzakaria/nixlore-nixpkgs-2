From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Mon, 28 Nov 2022 15:42:07 +0000
Message-ID: <201997.c1329318515@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1329318515
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error related to `futimens` looks like an SDK version problem to me. That was introduced in the 10.13 SDK, the bump to that is close to finished but not close enough to hold this back. So we'll either have to mark it broken on x86_64-darwin or try building it with `darwin.apple_sdk_11_0.callPackage`.
