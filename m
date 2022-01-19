From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 19 Jan 2022 16:52:56 +0000
Message-ID: <155655.c1016664121@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1016664121
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ: When `nscd` is disabled, extra NSS modules won't be accessible to the unstable binary. See the [new description](https://github.com/NixOS/nixpkgs/blob/ac1b307154bb6fd12708f5f8041cc575740c03b9/nixos/modules/services/system/nscd.nix#L29) of `nscd.enable`. Note that `nscd` is still enabled by default.
