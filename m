From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 20 Oct 2022 08:18:10 +0000
Message-ID: <173661.c1285125593@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#issuecomment-1285125593
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking without PR https://github.com/NixOS/nixpkgs/pull/189113


With this PR:
```
778M    /nix/store/g01d3rz12z3qwjs3bmwd8q5skhngadn8-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
778M    total
```
Without this PR:
```
du -shc --apparent-size $(readlink -f result/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso)
779M    /nix/store/0fbgh67sslf960l05pklwcj6pzf31yn0-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
779M    total
```

сс @MatthewCroughan @ck3d
