From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang: 24.3.4.13 -> 24.3.4.14 25.3.2.6 -> 25.3.2.7 26.1.1 -> 26.1.2
Date: Sat, 14 Oct 2023 13:19:48 +0000
Message-ID: <261000.c1762892548@nixpkgs.nixlore.dev>
In-Reply-To: <261000@nixpkgs.nixlore.dev>
References: <261000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261000#issuecomment-1762892548
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested them with following commands on macOS 14(aarch64-darwin) in a dumb way:
```console
$ nix build .#legacyPackages.aarch64-darwin.erlang_24
$ ./result/bin/erl # run successfully

$ nix build .#legacyPackages.aarch64-darwin.erlang_25
$ ./result/bin/erl # run successfully

$ nix build .#legacyPackages.aarch64-darwin.erlang_26
$ ./result/bin/erl # run successfully
```

I think that would be enough.
