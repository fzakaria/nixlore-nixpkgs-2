From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils 8.31 tests don't pass on AArch64 musl build
Date: Thu, 27 Feb 2025 20:02:40 +0000
Message-ID: <97351.c2688994162@nixpkgs.nixlore.dev>
In-Reply-To: <97351@nixpkgs.nixlore.dev>
References: <97351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97351#issuecomment-2688994162
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-build -A pkgsMusl.coreutils --argstr system aarch64-linux
/nix/store/vax4q4iscfmbymzjjhsfwbmwdsajddfd-coreutils-9.6
```

All good nowadays.
