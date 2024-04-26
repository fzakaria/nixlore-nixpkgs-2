From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Fri, 26 Apr 2024 10:47:16 +0000
Message-ID: <245519.c2079146074@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-2079146074
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build -f '<nixpkgs>' -I nixpkgs=flake:github:NixOS/nixpkgs/master cudaPackages_12.libcusparse --print-out-paths
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
/nix/store/x3fvp0j8m1scwbdpnib6kbdcm8zr0875-libcusparse-12.1.2.141
```
Cannot reproduce the original error anymore. I presume it's been fixed
