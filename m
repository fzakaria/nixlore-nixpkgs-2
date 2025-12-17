From: "kshen000" <kshen000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 17 Dec 2025 04:15:27 +0000
Message-ID: <225743.c3663562813@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3663562813
X-GitHub-Login: kshen000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I got the kernel patch and libcamera built for my 25.11 kernel 6.18.1 Dell Precision 5680 laptop. However, the webcam still doesn't work. I have the following 2 lines in my configuration.nix.
```
hardware.ipu6.enable = true;
hardware.ipu4.platform = "ipu6ep";
```
What else do I need to add the to the config file?
