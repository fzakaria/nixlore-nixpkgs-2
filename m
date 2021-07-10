From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: 3.17.8 -> 4.0.0
Date: Sat, 10 Jul 2021 11:22:00 +0000
Message-ID: <129833.c877621309@nixpkgs.nixlore.dev>
In-Reply-To: <129833@nixpkgs.nixlore.dev>
References: <129833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129833#issuecomment-877621309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129833` at 045128f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- claws-mail-gtk2
- claws-mail-gtk3
- nixos-install-tools

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:150:3:
```
    |
150 |   configureFlags =
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:127:15:
```
    |
127 |   patches = [ ./mime.patch ];
    |               ^
```
--------

Result of `nixpkgs-review pr 129833` at c0c0d205 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- claws-mail
- claws-mail-gtk2
- nixos-install-tools
