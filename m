From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 30 Mar 2023 13:44:11 +0000
Message-ID: <222273.c1490331521@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1490331521
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ulrikstrid!

- [x] I'll run `nix build .#ocamlPackages.torch` instead of full `nixpkgs-review`.

     ```console
     ❯ nix build .#ocamlPackages.torch
     ❯ readlink -f result
     /nix/store/8495ny7fx5qjgrk05aq40h40p3jl9nhq-ocaml4.14.1-torch-0.17
     ``` 
- [x] I'll also `rebase --autosquash` in the evening
