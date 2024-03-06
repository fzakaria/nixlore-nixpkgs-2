From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 06 Mar 2024 22:44:19 +0000
Message-ID: <225743.c1981983228@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1981983228
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting Success

With https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916499267

```
❯ cat /sys/class/dmi/id/product_sku 
LENOVO_MT_21HM_BU_Think_FM_ThinkPad X1 Carbon Gen 11
❯ cat /sys/class/dmi/id/product_name 
21HMCTO1WW
❯ uname -a
Linux x1 6.7.7 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar  1 12:42:00 UTC 2024 x86_64 GNU/Linux
❯ nixos-version 
23.11.20240304.617579a (Tapir)
```
Integrated @flokli 's solution in my [flake config](https://git.hoyer.xyz/harald/nixcfg/commit/897a92ea5745fcc6dbd954116914a4a5f0914c22#diff-550a91db25ba69f2b7545ea1820af183db472804). Thanks!

**Edit**: removed it again after a kernel lockup (also video quality not worth it)
