From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos-rebuild test suite
Date: Fri, 25 Mar 2022 11:47:32 +0000
Message-ID: <165426.c1078952465@nixpkgs.nixlore.dev>
In-Reply-To: <165426@nixpkgs.nixlore.dev>
References: <165426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165426#issuecomment-1078952465
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Profpatsch. `nixos-rebuild` should be tested by itself and whether the call to `switch-to-configuration` works as expected. The contents of `switch-to-configuration` can then be tested with the existing `switchTest`.
