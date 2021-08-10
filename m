From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Tue, 10 Aug 2021 08:13:16 +0000
Message-ID: <130116.c895825502@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-895825502
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the references newly introduced into the thunderbird (78) output with the current state:

```
/nix/store/91sv486bm73gpbb5gwr9wy0pgy26hd1a-adwaita-icon-theme-40.1.1     24.0M
/nix/store/xdzjml0rv66l35bq6wn1g4v3l3l03lpf-alsa-lib-1.2.5.1      33.7M
/nix/store/fdn45m0584raa6f5ibxj7z2hfzizbyly-cups-2.3.3-lib       172.2M
/nix/store/0rf3asqzklbn030gmdbpzfn0d395fia5-ffmpeg-4.4   267.2M
/nix/store/gcvb1d8xa7y2bjs3hz7zn8whwj4c6xxv-icu4c-69.1    72.8M
/nix/store/24bqk4achmxnqwklmz3apj1g7gsbgrih-libcanberra-0.30     334.3M
/nix/store/9cr0jkld9zlbgzw3mbwiikc34rgznjl3-libcxx-10.0.1         35.5M
/nix/store/1qf5plmnadp4ba5hkwsnmfrfql1q1yhh-libcxxabi-10.0.1      32.4M
/nix/store/dv714rl6xmlcicf0k88qp1ji5yb80maf-libglvnd-1.3.3        38.2M
/nix/store/cb5j4f7hfmjpgx3si97s6hvi9y708246-libkrb5-1.18          35.2M
/nix/store/p7984nz4h8nw2wgzbh9ywln5abfbqf27-libpulseaudio-14.2   181.7M
/nix/store/w6j05jimcxv0j72ky4af7yvic9qypk9q-libunwind-10.0.1      31.8M
/nix/store/v1x9cggyb408h49n9nhpwlzni4qdfhvx-libva-2.12.0          39.5M
/nix/store/0p3qhngsxb5ys6xlzr63vdbhvhkkrg1g-libXScrnSaver-1.2.3   35.7M
/nix/store/rj4il2h41y7vqfbymw68hr1ly3hfrkml-mesa-21.1.5   33.2M
/nix/store/bs699bzk1wmxid88lih2ih62caw0qpjq-pipewire-0.3.33-lib  371.4M
```

Not sure at all which of them we should remove again. The question really is if we want to have video (for example as HTML5 video tag in an email) playback support or a 100MB (761.2M vs 667.7M) smaller closure size.

And these are the ones that are lost:

```
/nix/store/lg104nh0szci8slz5z6494m457jm5y3p-gcc-10.3.0-lib        37.3M
/nix/store/qc9cbgkskg2rih078y9aqywwf8mx7zbc-gnupg-2.2.27         127.0M
/nix/store/0jsrf8s7hral8gvvgbrwq4j781f16acs-gpgme-1.16.0         128.0M
/nix/store/aghyyyljc626f3xv0ysfap2f045kl5q5-icu4c-67.1    72.4M
/nix/store/y8rc56fvllplp24dl56vjbm3bkvcpijm-libwebp-1.1.0         42.1M
```
