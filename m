From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 14 Jun 2023 15:27:09 +0000
Message-ID: <236278.c1591476351@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1591476351
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a nice hack! Thank you!

By the way, It didn't work even the code is successfully patched.

```ruby
  YASM::Command.run(
    command_path: '/nix/store/rms3655...-yasm-1.3.0/bin/yasm',
    ...
```

Of course, `yasm` is executable.

```sh
# ${lib.makeBinPath [ yasm ]}/yasm; false
yasm: No input files specified
```

I think in this situation, I need to contact the maintainer of the project.
