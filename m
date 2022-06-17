From: "CheariX" <CheariX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatic screen resize no longer works after upgrading to nixos 22.05
Date: Fri, 17 Jun 2022 13:40:47 +0000
Message-ID: <176644.c1158883671@nixpkgs.nixlore.dev>
In-Reply-To: <176644@nixpkgs.nixlore.dev>
References: <176644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176644#issuecomment-1158883671
X-GitHub-Login: CheariX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without manually adding `vmware`, it is set to:
```
nixos-option services.xserver.videoDrivers
Value:
[
  "amdgpu"
  "radeon"
  "nouveau"
  "modesetting"
  "fbdev"
]
```
