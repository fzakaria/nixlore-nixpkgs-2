From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 26 Oct 2023 18:15:57 +0000
Message-ID: <216245.c1781610395@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1781610395
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still doesn't work. Here's the error I'm getting:
> 
> ```
> Oct 26 21:05:06 io greetd[2530]: PAM unable to dlopen(/nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/security/pam_howdy.so): /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/gk9785yw44w60bpya3bj8il5lc971d2n-inih-57/lib/libINIReader.so.0)
> ```
> 
> EDIT: the problem is with my system most likely, as I'm still running glibc 2.37.

🤔 I may or may not run into that same issue on my system since my flake's using the more recent nixpkgs (the one from the 24th). Will let you know when I get the system installed
