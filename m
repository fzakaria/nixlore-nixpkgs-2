From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: 1.8.0 -> 1.9.0
Date: Thu, 15 Apr 2021 08:47:00 +0000
Message-ID: <119515.c820242745@nixpkgs.nixlore.dev>
In-Reply-To: <119515@nixpkgs.nixlore.dev>
References: <119515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119515#issuecomment-820242745
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119515` at 2242595a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mailspring

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin' doesn't match anything in file '/nix/store/p4vdvjrxmm4wrxp8fsg8b6hzb8ca9526-mailspring-1.9.0/share/applications/Mailspring.desktop'
Near pkgs/applications/networking/mailreaders/mailspring/default.nix:81:0:
```
   |
81 |     description = "A beautiful, fast and maintained fork of Nylas Mail by one of the original authors";
   | ^
```
