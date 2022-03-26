From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cppcheck: 2.7 -> 2.7.3
Date: Sat, 26 Mar 2022 16:22:16 +0000
Message-ID: <165421.c1079726340@nixpkgs.nixlore.dev>
In-Reply-To: <165421@nixpkgs.nixlore.dev>
References: <165421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165421#issuecomment-1079726340
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggest adding `doCheck = true;` as the tests pass for me, nixos x86_64 & macos 10.15.

Good idea, done.

I also tested it on aarch64, through emulation (`boot.binfmt.emulatedSystems = [ "aarch64-linux" ]`).
