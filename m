From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: 1.10.6 -> 1.10.8
Date: Sun, 10 Apr 2022 03:04:08 +0000
Message-ID: <168087.c1094165181@nixpkgs.nixlore.dev>
In-Reply-To: <168087@nixpkgs.nixlore.dev>
References: <168087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168087#issuecomment-1094165181
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the darwin [test failure](https://logs.nix.ci/?key=nixos/nixpkgs.168087&attempt_id=440ddb78-a5ae-4363-bfcc-9095b0fde753), looks like there is https://github.com/ebassi/graphene/issues/246 ("ray and simd tests fail on i686") :eyes: 
Shall we patch away failing tests or just disable all tests or wait for upstream?

Update: patched away.
