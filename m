From: "rtldg" <rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Wed, 29 Jul 2020 23:10:48 +0000
Message-ID: <93955.c665976401@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665976401
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VSCode is pulling nss from atomEnv which is it at pkgs/applications/editors/atom/env.nix

On Wed, Jul 29, 2020 at 22:58, Matthew Levan <notifications@github.com> wrote:

> This might be related, but vscode doesn't connect to the network either. I tried overriding it with nss 3.44 but apparently it doesn't depend on it:
>
> building Nix...
> building the system configuration...
> error: anonymous function at /nix/store/6v24x81y505p8i9ghnx7hd4m83lr1w43-nixos-20.09pre236091.28fce082c8c/nixos/pkgs/applications/editors/vscode/with-extensions.nix:1:1 called with unexpected argument 'nss', at /nix/store/6v24x81y505p8i9ghnx7hd4m83lr1w43-nixos-20.09pre236091.28fce082c8c/nixos/lib/customisation.nix:69:16
> (use '--show-trace' to show detailed location information)
>
> —
> You are receiving this because you commented.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665972594), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/ANKCNYFSWKCBS6I6M7CDB5TR6CSSHANCNFSM4PIOMK2A).
