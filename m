From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2020-06-23 -> 2020-07-28
Date: Mon, 27 Jul 2020 07:52:25 +0000
Message-ID: <93945.c664181546@nixpkgs.nixlore.dev>
In-Reply-To: <93945@nixpkgs.nixlore.dev>
References: <93945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93945#issuecomment-664181546
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be too late to leave it unfixed? The hydra module and release notes for 20.03 already strongly encouraged a migration to `hydra-unstable`, where hydra-unstable is

```nix
  hydra-unstable = callPackage ./common.nix {
    version = "2020-06-23";
```

I don't know how, or if, I could migrate back to an older Hydra.

Also, we could remove or alias `nixHydra` after https://github.com/NixOS/hydra/issues/794 gets fixed.

cc @Ma27
