From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 22 Oct 2024 14:24:48 +0000
Message-ID: <225743.c2429437779@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2429437779
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reporting partial success - working on Zoom but very temperamental (unstable, shuts itself off, freezes frequently, refuses to start after working) so not yet reliable.

Thinkpad Carbon X1 - 11th gen (Raptor Lake)

```
hardware.ipu6 = {
  enable = true;
  platform = "ipu6ep";
};
boot.kernelPackages = pkgs.linuxPackages_latest; # actually 6.11.4
```

with the patch linked by @matejc
