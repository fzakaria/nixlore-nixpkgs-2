From: "Mommessc" <Mommessc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 08 Jul 2026 08:16:38 +0000
Message-ID: <225743.c4912769574@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-4912769574
X-GitHub-Login: Mommessc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Reporting Success on Dell Precision 5490**

After upgrading to 26.05 and latest kernel (7.1.3) my webcam finally works! (Tried on Zoom and the webrtc thingy)

```
$ nixos-version                 
26.05.4364.0ad6f47ea4fe (Yarara)
$ uname -a
Linux floorfilla 7.1.3 #1-NixOS SMP PREEMPT_DYNAMIC Sat Jul  4 11:45:09 UTC 2026 x86_64 GNU/Linux
```

I only have this in my configuration:
```
hardware.ipu6 = {
    enable = true;
    platform = "ipu6epmtl";
  };
```
