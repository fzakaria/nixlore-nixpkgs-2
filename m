From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: remove LTS variant
Date: Mon, 16 Aug 2021 09:52:58 +0000
Message-ID: <98200.r730528456@nixpkgs.nixlore.dev>
In-Reply-To: <98200@nixpkgs.nixlore.dev>
References: <98200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98200#pullrequestreview-730528456
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add an alias to `pkgs/top-level/aliases.nix` that says something like
```
openvswitch-lts = throw "openvswitch-tls has been removed from nixpkgs, as it was unmaintained."; # added 2021-08-15
```
