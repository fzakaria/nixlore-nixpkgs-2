From: "haze" <haze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Fri, 18 Jun 2021 20:48:57 +0000
Message-ID: <95903.c864266740@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-864266740
X-GitHub-Login: haze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone able to compile nix on `aarch64-darwin`?

I'm running into this:
```
error: a 'aarch64-darwin' with features {} is required to build '/nix/store/lx0k17qsdckm1y2m944nwq7y73xl7ks2-nix-2.4pre19700101_e6150de.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
```

I realize that my nix is running under rosetta, but I'm unsure on how to build nix without using the emulated variant.
