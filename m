From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 14:20:58 +0000
Message-ID: <119319.c818775546@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818775546
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used this configuration:
```
  imports = [
...
    <nixpkgs/nixos/modules/profiles/hardened.nix>
  ];

  nix = {
...
    useSandbox = true;

```
