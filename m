From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update system with home-manager and `podman`
Date: Fri, 04 Mar 2022 01:48:14 +0000
Message-ID: <162694.c1058744761@nixpkgs.nixlore.dev>
In-Reply-To: <162694@nixpkgs.nixlore.dev>
References: <162694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162694#issuecomment-1058744761
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -f. -iA podman
installing 'podman-wrapper-4.0.2'
building '/nix/store/l5mbkbd0mz2y1990wdsnvbhjm37df09h-user-environment.drv'...
warning: skipping dangling symlink '/nix/store/5z3fngz1sp8jini75wjm4xknb8x52h0i-user-environment/etc'
warning: skipping dangling symlink '/nix/store/5z3fngz1sp8jini75wjm4xknb8x52h0i-user-environment/lib'
```

Seems `home-manager` turns the warnings into an error.
