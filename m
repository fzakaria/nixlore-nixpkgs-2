From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 01 May 2021 08:32:05 +0000
Message-ID: <119132.c830580702@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-830580702
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one question, have you tried running the release with a systemd service?

yes of course ^^

The NixOS test should attest that the release works and can reply to HTTP request (here is the [ofborg proof](https://logs.nix.ci/?key=nixos/nixpkgs.119132&attempt_id=9f0d3207-64aa-4fdd-9605-d270bef8a6a1)).

Are you using this PR, or is this experimentation? If this is experimentation, could you share your systemd service? Maybe we should start a discussion on the nixos discourse to avoid cluttering this PR.

From the [Erlang documentation](https://erlang.org/doc/apps/erts/crash_dump.html) you could ask the VM to dump its crash into the state directory:

> The system writes the crash dump in the current directory of the emulator or in the file pointed out by the environment variable (whatever that means on the current operating system) ERL_CRASH_DUMP. For a crash dump to be written, a writable file system must be mounted.
