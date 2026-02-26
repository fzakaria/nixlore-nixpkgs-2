From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation issue with linker search paths
Date: Thu, 26 Feb 2026 21:25:03 +0000
Message-ID: <139966.c3969319320@nixpkgs.nixlore.dev>
In-Reply-To: <139966@nixpkgs.nixlore.dev>
References: <139966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139966#issuecomment-3969319320
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone see this issue again, please, please let us know! We are trying to figure out what is going on here!

1. Copy the build *full* log, not just the linker error
2. Upload the full, exact Nix code and CLI command ran. We would like to know the exact Nixpkgs commit used, the source code, and how it was invoked. Please lock your inputs! Either with flakes or another locking method. 
3. Build it again, and this time set `env.RUSTFLAGS= "-Clink-arg=-v -Wlinker-messages"` and upload the full build log, nix source code, and cli command used.
