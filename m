From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expand support for and document systemd-cryptenroll
Date: Sun, 05 Dec 2021 08:15:56 +0000
Message-ID: <139433.c986185885@nixpkgs.nixlore.dev>
In-Reply-To: <139433@nixpkgs.nixlore.dev>
References: <139433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139433#issuecomment-986185885
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry for commenting on a closed issue)

I'm still being asked for the password, though the configuration went fine, Can you please share your configuration? maybe I'm just missing something?

running `nixos-unstable`

I have this in my config:

```nix
  environment.etc.crypttab = {
    enable = true;
    text = ''
      crypted /dev/nvme0n1p2 - tpm2-device=auto
    '';
  };
```
