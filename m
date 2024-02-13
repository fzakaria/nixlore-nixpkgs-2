From: "Linux-DADDY" <Linux-DADDY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Tue, 13 Feb 2024 06:05:52 +0000
Message-ID: <241992.c1940480177@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1940480177
X-GitHub-Login: Linux-DADDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beeper is broke now, Version: 3.85.17 on stable branch, and Version: 3.94.20 on unstable branch. 

Here is the build result of the beeper unstable branch package
``` building '/nix/store/62iw4skrq68wa0s2lprwbxinqwg9r0nj-beeper-3.94.20-build-240202yjfv5ggow-x86_64.AppImage.drv'...
trying https://download.todesktop.com/2003241lzgn20jd/beeper-3.94.20-build-240202yjfv5ggow-x86_64.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (7) Failed to connect to download.todesktop.com port 443 after 35 ms: Couldn't connect to server
error: cannot download beeper-3.94.20-build-240202yjfv5ggow-x86_64.AppImage from any mirror
error: builder for '/nix/store/62iw4skrq68wa0s2lprwbxinqwg9r0nj-beeper-3.94.20-build-240202yjfv5ggow-x86_64.AppImage.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/yd3jx5pm5vx5i1j9jk9l12kgkjmkhxax-beeper-3.94.20-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fgik1nfaiwp43chqw8ar1sqdrz01hfxs-beeper-3.94.20-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ghv28y91f13gcjhmi9b2csf9s74lvq6-beeper-3.94.20-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kqhazhgc0zy1yinmig4d5ygkdykg3jbn-beeper-3.94.20.drv' failed to build
error: 2 dependencies of derivation '/nix/store/522amzxb07jk25irsd3v071zg9rx4k4c-beeper-3.94.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mj4q69b8zsmp9nyzgwgfh8wp7gpc6jnj-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yda0l57cbhzh9jdsafzdwdg6qz42wz4s-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z3xbm0yk1hfi8g0z17dcq4m12rlngjm6-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5gxfsapi52dzvb7bm5akdygkkjr0awv4-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rgdn0kb5ws1fh6gb0yi4inyj7003yy4n-X-Restart-Triggers-dbus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qj5azby6myqwk2h8y5qvd6wi91rvbv94-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p0ib9xvb8s2d3wp162fi9xy32rnmzv0f-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qvdjsn991q1rxw72gvjbl7hj922diysw-unit-dbus.service.drv' failed to build
error: 3 dependencies of derivation '/nix/store/rvyz2mr83h37yh0lb6zn0a0imckhifmi-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jfz7mddllyab4f3harrbl2vy8ln7ar49-user-units.drv' failed to build
error: 4 dependencies of derivation '/nix/store/cyh76bixs6pmmf9n0vfylaawda3j8j7v-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k2rz324xsv76d1axpwn9iy1y67vfgms0-nixos-system-NIX_OS-23.11.4195.809cca784b9f.drv' failed to build ```
