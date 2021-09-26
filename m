From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio is missing most of the text in the main interface
Date: Sun, 26 Sep 2021 17:05:19 +0000
Message-ID: <138134.c927337922@nixpkgs.nixlore.dev>
In-Reply-To: <138134@nixpkgs.nixlore.dev>
References: <138134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138134#issuecomment-927337922
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue and the PR does *not* solve it... Please let me know what information I can provide to help you in debugging.

# Output of `rstudio`
```
Use of deprecated not thread-safe setter, use setUrlRequestInterceptor instead.
Use of deprecated not thread-safe setter, use setUrlRequestInterceptor instead.
```

# Output of `nix-info -m`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.142, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre318500.51bcdc4cdaa, home-manager, nix-ld"`
 - channels(sirc): `"home-manager, nixpkgs-21.11pre308613.fd9984fd9a9"`
 - nixpkgs: `/home/sirc/.nix-defexpr/channels/nixpkgs`
```
