From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: add patch for CVE-2021-32055
Date: Sun, 30 May 2021 15:49:09 +0000
Message-ID: <124960.c851020356@nixpkgs.nixlore.dev>
In-Reply-To: <124960@nixpkgs.nixlore.dev>
References: <124960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124960#issuecomment-851020356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124960` at edcde75b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- neomutt

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/mailreaders/neomutt/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
