From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Mon, 08 Nov 2021 06:01:32 +0000
Message-ID: <144197.r799714788@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#pullrequestreview-799714788
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that I'm on macOS 12.0.1, and the failures are related to something with the new OS. See #144704. Otherwise LGTM.

```ShellSession
$ nix log /nix/store/p9paag2s3w2yn9qa8wwp0x0ly0vyiviw-nix-template-0.1.4.drv | ix
http://ix.io/3EmL

$ nix log /nix/store/0xrssgmjll1007hk1xjcy37qd6ij76d1-crate2nix-0.10.0.drv | ix
http://ix.io/3EmM

$ nix log /nix/store/s3w8rc65yavcqyjj6qh7hs2364r5fp19-nix-du-0.4.1.drv | ix
http://ix.io/3EmP
```

Reviewed-by: siraben <siraben@users.noreply.github.com>
