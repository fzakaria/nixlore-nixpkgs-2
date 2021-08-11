From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 217 -> 234
Date: Wed, 11 Aug 2021 22:50:35 +0000
Message-ID: <133485.c897211676@nixpkgs.nixlore.dev>
In-Reply-To: <133485@nixpkgs.nixlore.dev>
References: <133485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133485#issuecomment-897211676
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cantoolz` builds ok for me on NixOS x86_64.

```
❯ nix-build . -A cantoolz
/nix/store/ncqza9wyxklbp8y8b00z4jkn5yli72vb-cantoolz-3.7.0

❯ nix-build /nix/store/zs65kddxy08l67nkdkcy01h30xvfysnw-cantoolz-3.7.0.drv
/nix/store/ncqza9wyxklbp8y8b00z4jkn5yli72vb-cantoolz-3.7.0
```
