From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 22 Jun 2024 12:55:36 +0000
Message-ID: <225743.c2184023383@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2184023383
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit dispapointed.

- The "own ipu fail" info in `dmesg` let me think that wayland or X is irrelevant because the problem seems to happen on kernel space.
- I tried the configuration of my collegue who have a working camera (same dell XPS, their config is a flake with pinning of everything, the only difference is in the user name that I changed, disk mapping, btrfs vs ext and the console keymap). Does not work.
- The collegue who had never been able to start the camera and actually gave up one year ago decided to give a try, updated to latest nixpkgs, set the `hardware.ipu6.enable = true` option, with correct `platform = "ipu6ep"` and it started to work immediately.

My next try will be to install window and confirm that the camera is working, maybe it is just dead since the beginning.
