From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: util-linuxMinimal
Date: Tue, 18 Jul 2023 11:46:18 +0000
Message-ID: <244000.c1640063320@nixpkgs.nixlore.dev>
In-Reply-To: <244000@nixpkgs.nixlore.dev>
References: <244000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244000#issuecomment-1640063320
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't just affecting `util-linuxMinimal`, I also get it for `util-linux`:
```
error: builder for '/nix/store/ahnhcwziwkh47rf1d212l523lfl4ns3j-util-linux-2.39.drv' failed to produce output path for output 'mount' at '/nix/store/dl914ycgicna9b9nvkzsfg179iimhx8s-util-linux-2.39-mount'
```

And it's not only aarch64:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(djm): `"home-manager, nixpkgs, unstable"`
 - nixpkgs: `/Users/djm/.nix-defexpr/channels/nixpkgs`
 - ```
