From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-17
Date: Wed, 20 Sep 2023 20:59:54 +0000
Message-ID: <255658.c1728418010@nixpkgs.nixlore.dev>
In-Reply-To: <255658@nixpkgs.nixlore.dev>
References: <255658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255658#issuecomment-1728418010
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was:
```
++<<<<<<< HEAD
 +- [systemd](https://systemd.io) has been updated from v253 to v254, see [the release notes](https://github.com/systemd/systemd/blob/v254/NEWS#L3-L659) for more information on the changes.
 +    - `boot.resumeDevice` **must be specified** when hibernating if not in EFI mode.
 +    - systemd may warn your system about the permissions of your ESP partition (often `/boot`), this warning can be ignored for now, we are looking
 +      into a satisfying solution regarding this problem.
 +    - Updating with `nixos-rebuild boot` and rebooting is recommended, since in some rare cases the `nixos-rebuild switch` into the new generation on a live system might fail due to missing mount units.
 +
++||||||| 737d7e6765f0
++=======
+ - [`sudo-rs`], a reimplementation of `sudo` in Rust, is now supported.
+   Switching to it (via `security.sudo.package = pkgs.sudo-rs;`) introduces
+   slight changes in default behaviour, due to `sudo-rs`' current limitations:
+   - terminfo-related environment variables aren't preserved for `root` and `wheel`;
+   - `root` and `wheel` are not given the ability to set (or preserve)
+     arbitrary environment variables.
+ 
+ [`sudo-rs`]: https://github.com/memorysafety/sudo-rs/
+ 
+ 
++>>>>>>> origin/master
```
keeping both
