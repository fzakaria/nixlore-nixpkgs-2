From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Thu, 24 Aug 2023 15:13:49 +0000
Message-ID: <248187.c1691874118@nixpkgs.nixlore.dev>
In-Reply-To: <248187@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#issuecomment-1691874118
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed something broke but due to an upstream change most likely, it seems the archive that was getting pulled is not longer working : https://hydra.nixos.org/build/232703803/nixlog/1

Is there any way to avoid this kind of breakage ? What would be an action I could take to achieve this ?
 
```
unpacking source archive /nix/store/psxah9s2qmnqzvhafrmdqkqizrj5vaxb-azure-mgmt-storage-21.0.0.zip
do not know how to unpack source archive /nix/store/psxah9s2qmnqzvhafrmdqkqizrj5vaxb-azure-mgmt-storage-21.0.0.zip
```
I need to open a PR to bump `azure-mgmt-storage`, latest release is : https://pypi.org/project/azure-mgmt-storage/21.1.0/
