From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 20:06:27 +0000
Message-ID: <247909.r1579284016@nixpkgs.nixlore.dev>
In-Reply-To: <247909@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#pullrequestreview-1579284016
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`meta` is missing [`platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms). That should really be set. Could you please add it?

`meta.changelog` would also be nice. With the proposed other changes to the file:

```nix
    changelog = "https://github.com/cococry/Ragnar/releases/tag/${finalAttrs.version}";
```
