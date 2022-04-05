From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-cli: support cross compile
Date: Tue, 05 Apr 2022 13:15:17 +0000
Message-ID: <167267.c1088690576@nixpkgs.nixlore.dev>
In-Reply-To: <167267@nixpkgs.nixlore.dev>
References: <167267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167267#issuecomment-1088690576
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how could I test this on my x86 machine if possible ?
> 
> With `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` in configuration.nix?

Never mind, that's for native compilation.
