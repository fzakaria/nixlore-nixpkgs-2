From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 10:33:00 +0000
Message-ID: <121113.c830003344@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-830003344
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adventurous users who want to try out zfs with an unsupported kernel can just set
```nix
{
  nixpkgs.config.allowBroken = true;
}
```
in their `/etc/nixos/configuration.nix`. (It would be nice if there was `allowBrokenPredicate` to selectively allow broken packages, but that is a separate issue)
