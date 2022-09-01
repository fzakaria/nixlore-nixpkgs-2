From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Thu, 01 Sep 2022 14:21:41 +0000
Message-ID: <189113.c1234352462@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#issuecomment-1234352462
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan nope. Same error.

I'd love to help better but I'm out of my depth with the flakes magic. I would like this to be possible other than setting `to` to a path directly...
```nix
nix.registry.nixpkgs.to = {
  type = "path";
  path = pkgs.path;
};
```
