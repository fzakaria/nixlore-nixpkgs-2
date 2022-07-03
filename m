From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 19:22:33 +0000
Message-ID: <180012.c1173157252@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173157252
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Please fix:
>       
>       * The commit message should have an arrow, like `darktable: 3.8.1 -> 4.0.0`
>         (As described at: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches)
> 
>     * Builds and runs for me. (linux-x86_64)
> 
>     * Wondering: Upstream requires latest/current `lua` (5.4) but in nixpkgs `lua` (without version) references to an older lua (5.2). Still seems to work but _maybe_ `lua` alias should reference to latest/current `lua`. (But I'm not qualified to judge on this. My knowledge of Lua is non-existent.) [My preference would be to have `lua` (without version) to refer to latest version of it.]

Regarding the version of lua, the change was in version 3.8.0 so I'm not sure if bumping the version is required to be honest, but just in case I will bump it as well.
