From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use vendored vulkan-headers to fix build
Date: Fri, 14 Apr 2023 20:12:28 +0000
Message-ID: <225985.c1509191372@nixpkgs.nixlore.dev>
In-Reply-To: <225985@nixpkgs.nixlore.dev>
References: <225985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225985#issuecomment-1509191372
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Krutonium It seems to be building for me from your flake:

```
nix build --rebuild --print-out-paths --inputs-from git+https://gitea.krutonium.ca/Krutonium/NixOS.git nixpkgs-master#mangohud
/nix/store/97iii8iicfsgaa8hcdvx8fdvpls7k9mv-mangohud-0.6.8-man
/nix/store/szharnvp56vmmqqj2h79p47547263bxp-mangohud-0.6.8
```

It's also building on hydra now: https://hydra.nixos.org/job/nixpkgs/trunk/mangohud.x86_64-linux/all
