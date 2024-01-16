From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 16 Jan 2024 21:17:50 +0000
Message-ID: <190129.c1894527383@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1894527383
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee great!

@GGG-KILLER

- aarch64-linux: timeout.  it looks like it was in the middle of a normal build, so I think this is okay.  I built this myself on qemu and it worked, it just took ages.
- x86_64-darwin: swift compiler error.  I'm looking at this now.  I haven't been able to do a full built on this platform, but I can reproduce the error.  For some reason there are quite a few differences (between aarch64 and x64) in the environment that impact swift compilation.  I'm new to swift, so I'm just digging through how the compiler functions and finds modules, etc.
