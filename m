From: "d12frosted" <d12frosted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker failures when building Haskell libraries on macos
Date: Fri, 13 Aug 2021 04:28:08 +0000
Message-ID: <126042.c898183136@nixpkgs.nixlore.dev>
In-Reply-To: <126042@nixpkgs.nixlore.dev>
References: <126042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126042#issuecomment-898183136
X-GitHub-Login: d12frosted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @siraben, apologies for late reply, I was in travel mode.

So my `PATH` is:

```
/Users/d12frosted/.config/bin /Users/d12frosted/.local/bin /Users/d12frosted/.nix-profile/bin /run/current-system/sw/bin /nix/var/nix/profiles/default/bin /usr/local/bin /usr/bin /bin /usr/sbin /sbin /Users/d12frosted/.nix-profile/bin /run/current-system/sw/bin /nix/var/nix/profiles/default/bin
```

I specifically append few things to the `PATH` to make sure that my scripts are available :) But for sanity of the experiment, I tried building with the following `PATH`:

```
/Users/d12frosted/.nix-profile/bin /run/current-system/sw/bin /nix/var/nix/profiles/default/bin /usr/local/bin /usr/bin /bin /usr/sbin /sbin /Users/d12frosted/.nix-profile/bin /run/current-system/sw/bin /nix/var/nix/profiles/default/bin
```

And it worked 🤔
