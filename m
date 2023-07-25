From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Tue, 25 Jul 2023 09:28:52 +0000
Message-ID: <245250.c1649462437@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#issuecomment-1649462437
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to add or document that you can run
```
      ${config.nix.package}/bin/nix-store --load-db < /nix/store/nix-path-registration

```
From `closureInfo`

To get a working NixOS (non appliance) image if nix binary is in the target image

Like here:

https://github.com/arianvp/server-optimised-nixos/blob/9e3de35bb5885c22695b953976466aa3c15ac8cc/modules/base.nix#L39
