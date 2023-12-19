From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:24:23 +0000
Message-ID: <251687.c1862752991@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1862752991
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first commit "[Implement basic Nginx configuration for Cryptpad](https://github.com/NixOS/nixpkgs/commit/bf4b1394d227f0a898b10e16445b763337812517)" adds the simplified Nginix config. I've done some additional work that you are free to look at in following commits. Note that I wasn't able to test any of this. I still need to learn how I can quickly try this out on my own server without too much hassle. I can't run the tests on macOS. I'll need to setup a NixOS VM. Maybe I'll try that this afternoon.

`nix -L build -f . nixosTests.cryptpad` will run a VM so I believe it could work on MacOS but I haven't tried; if that works you can also evaluate `nixosTests.cryptpad.driver` and run `./result/bin/nixos-test-driver --interactive` for further debugging (some example in https://blog.thalheim.io/2023/01/08/how-to-execute-nixos-tests-interactively-for-debugging/ )
But yeah for real tests running in a VM or similar would probably be easier
