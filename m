From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Tue, 02 Aug 2022 01:14:27 +0000
Message-ID: <184597.c1201905265@nixpkgs.nixlore.dev>
In-Reply-To: <184597@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#issuecomment-1201905265
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Going to try a different approach here, but this will require a mass rebuild if this ends up fixing the `x86_64-darwin` build, so I've converted this PR to a draft to make sure nobody merges this to `master`. (A separate PR will have to be made to `staging`, if this works.)

Can you please change the line `rust_1_62 = callPackage ...` in `all-packages.nix` to `rust_1_62 = darwin.apple_sdk_11_0.callPackage ...`? After we confirm if this works or not, we can revert that change, and merge this after marking it as broken, so this won't have to wait on the next staging iteration.~~

Never mind, I'm not sure if this will fix things. (Why doesn't GitHub strike through that text!?)
