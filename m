From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to start bluetooth service
Date: Fri, 19 Feb 2021 15:27:31 +0000
Message-ID: <113694.c782147377@nixpkgs.nixlore.dev>
In-Reply-To: <113694@nixpkgs.nixlore.dev>
References: <113694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113694#issuecomment-782147377
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contents of `/nix/store/f6dcfbzj6wx7dm2lp1knwi7xlm149hnd-system-units/bluetooth.service.d/overrides.conf` are:

```
[Unit]
X-RestartIfChanged=false

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/0xp8gwa4cpan93y4qj75l9pasdyfwhh3-glibc-locales-2.32-35/lib/locale/locale-archive"
Environment="PATH=/nix/store/0y7rv26ffa359wvqd3js94cn73z882fg-coreutils-8.32/bin:/nix/store/xnqg9p7hz040hqjw3z0dphagmgz9ld1n-findutils-4.7.0/bin:/nix/store/fbkni3i1sjfxnfld8f6dmrri1f0q5y6i-gnugrep-3.6/bin:/nix/store/r19q2xb4qw4l9v13hi1zgjrw5sd5dg0x-gnused-4.8/bin:/nix/store/nwpwnz9ghydmqiic0psjc8gl4jlw9fmc-systemd-247.2/bin:/nix/store/0y7rv26ffa359wvqd3js94cn73z882fg-coreutils-8.32/sbin:/nix/store/xnqg9p7hz040hqjw3z0dphagmgz9ld1n-findutils-4.7.0/sbin:/nix/store/fbkni3i1sjfxnfld8f6dmrri1f0q5y6i-gnugrep-3.6/sbin:/nix/store/r19q2xb4qw4l9v13hi1zgjrw5sd5dg0x-gnused-4.8/sbin:/nix/store/nwpwnz9ghydmqiic0psjc8gl4jlw9fmc-systemd-247.2/sbin"
Environment="TZDIR=/nix/store/rj6lzw68zhj9vacgaa0y4g4c5yw858f6-tzdata-2020f/share/zoneinfo"



ExecStart=
ExecStart=/nix/store/vjajymkc6rd0ach79rvw4mx80w07q3xq-bluez-5.55/libexec/bluetooth/bluetoothd '-f /etc/bluetooth/main.conf'
```

Executing `/nix/store/vjajymkc6rd0ach79rvw4mx80w07q3xq-bluez-5.55/libexec/bluetooth/bluetoothd '-f /etc/bluetooth/main.conf'` produces:
```
Missing argument for -f
```
