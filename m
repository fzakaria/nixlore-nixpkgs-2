From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.sd_image_new_kernel.aarch64-linux is not building on Hydra
Date: Tue, 22 Feb 2022 00:39:21 +0000
Message-ID: <161296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161296
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It [looks like] nixos.sd_image_new_kernel.aarch64-linux was being built daily by Hydra, but it stopped on January 10. 

As a result, the new-kernel SD image is stuck with kernel 5.15.13. I think there might be an upstream kernel bug in subsequent releases, and it would be nice to have a Hydra-built SD image to test with.

[looks like]: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux

### Notify maintainers

@samueldr since it looks like he added the new-kernel image originally

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161296
