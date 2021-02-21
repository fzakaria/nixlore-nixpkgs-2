From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-problem-detector: 0.8.6 -> 0.8.7
Date: Sun, 21 Feb 2021 01:49:08 +0000
Message-ID: <113856.c782779795@nixpkgs.nixlore.dev>
In-Reply-To: <113856@nixpkgs.nixlore.dev>
References: <113856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113856#issuecomment-782779795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113856` at 2b2772fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- node-problem-detector <https://gist.github.com/7845c534cff1f9adddbb4b8964d32a19>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/node-problem-detector/default.nix:34:3:
```
   |
34 |   buildFlagsArray = [
   |   ^
```
