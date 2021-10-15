From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emergency.service is broken & plymouth
Date: Fri, 15 Oct 2021 22:55:14 +0000
Message-ID: <141801.c944793100@nixpkgs.nixlore.dev>
In-Reply-To: <141801@nixpkgs.nixlore.dev>
References: <141801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141801#issuecomment-944793100
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

though we have this
https://github.com/NixOS/nixpkgs/blob/0281ba6ace51fbf468aed8286f8c619ed25b5f01/nixos/modules/system/boot/plymouth.nix#L225

```
    boot.initrd.preFailCommands = mkBefore ''
      plymouth quit --wait
    '';
```

so we probably don't need to make any changes
