From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraUpFlags option
Date: Fri, 28 Jul 2023 20:31:00 +0000
Message-ID: <245570.r1552922020@nixpkgs.nixlore.dev>
In-Reply-To: <245570@nixpkgs.nixlore.dev>
References: <245570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245570#pullrequestreview-1552922020
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm ok with the changes.

However, I would have replaced the `package` attribute with this single one liner:

```nix
  package = lib.mkPackageOptionMD pkgs "tailscale" {
```

Do you think you can add this as well ?

Reviewed-by: drupol <drupol@users.noreply.github.com>
