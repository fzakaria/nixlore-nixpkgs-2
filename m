From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problem building alacritty
Date: Mon, 03 Jan 2022 13:54:44 +0000
Message-ID: <153304.c1004107761@nixpkgs.nixlore.dev>
In-Reply-To: <153304@nixpkgs.nixlore.dev>
References: <153304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153304#issuecomment-1004107761
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems specific to MacOS. I can reproduce this on my M1 machine, not on NixOS. Not sure if it's even specific to `aarch64-darwin` as opposed to `x86_64-darwin`.

**Update**:
I can install it if I take `alacritty` from 
```nix
{
      pkgsCompat = import unstable {
        system = "x86_64-darwin";
      };
}
```

so it appears to be specific to `aarch64`
