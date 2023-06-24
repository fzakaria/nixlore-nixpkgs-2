From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: init at unstable-2023-05-31
Date: Sat, 24 Jun 2023 05:44:46 +0000
Message-ID: <239462.r1496362911@nixpkgs.nixlore.dev>
In-Reply-To: <239462@nixpkgs.nixlore.dev>
References: <239462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239462#pullrequestreview-1496362911
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package built fine on x86_64-linux. Although, is this supposed to work with GPUs only?


```

[nix-shell:~/.cache/nixpkgs-review/pr-239462]$ ./results/wl-screenrec/bin/wl-screenrec
Using output eDP-1
0 fps
Cannot load libcuda.so.1
[AVHWDeviceContext @ 0x55f894bb2f80] libva: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[AVHWDeviceContext @ 0x55f894bb2f80] Failed to initialise VAAPI connection: 1 (operation failed).
thread 'main' panicked at 'assertion failed: `(left == right)`
  left: `-5`,
 right: `0`', src/avhw.rs:27:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
