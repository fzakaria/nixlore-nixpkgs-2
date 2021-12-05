From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expand support for and document systemd-cryptenroll
Date: Sun, 05 Dec 2021 08:26:47 +0000
Message-ID: <139433.c986187052@nixpkgs.nixlore.dev>
In-Reply-To: <139433@nixpkgs.nixlore.dev>
References: <139433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139433#issuecomment-986187052
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, as expected: 

```
sudo /run/current-system/systemd/lib/systemd/systemd-cryptsetup attach crypted /dev/nvme0n1p2 - tpm2-device=auto
Volume crypted already active.
```

did you tweak something under this config: https://github.com/ivankovnatsky/nixos-config/blob/main/hosts/thinkpad/boot.nix#L13 ?
