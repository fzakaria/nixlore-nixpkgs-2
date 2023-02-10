From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.2.3 -> 0.2.4
Date: Fri, 10 Feb 2023 19:26:26 +0000
Message-ID: <215709.c1426242222@nixpkgs.nixlore.dev>
In-Reply-To: <215709@nixpkgs.nixlore.dev>
References: <215709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215709#issuecomment-1426242222
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64:

error: builder for '/nix/store/4lgap5ik2qny53bny8np14jddqrp0ywk-river-0.2.4.drv' failed with exit code 132;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0zcmis2vrz3fz1i9lslsh42cssccpcdm-source
       > source root is source
       > patching sources
       > building
       > no Makefile or custom buildPhase, doing nothing
       > installing
       > /nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1574:    22 Illegal instruction     (core dumped) zig build -Drelease-safe -Dcpu=baseline -Dxwayland -Dman-pages --prefix $out install
