From: "alDuncanson" <alDuncanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support earlier versions of Angular
Date: Fri, 21 Mar 2025 04:44:56 +0000
Message-ID: <178164.c2742265729@nixpkgs.nixlore.dev>
In-Reply-To: <178164@nixpkgs.nixlore.dev>
References: <178164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178164#issuecomment-2742265729
X-GitHub-Login: alDuncanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just curious, I can't seem to find the existing Angular 14 package in nixpkgs. Has it been removed?

@Lindenk the angular cli is available as a scoped package under the `nodePackages` package set.

You can reference it with:
```nix
nixpkgs.nodePackages."@angular/cli"
```

Here's a thread on the NixOS Discourse if you run into issues and need some help: https://discourse.nixos.org/t/how-do-i-install-scoped-packages-via-nix/47343
