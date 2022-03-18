From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Fri, 18 Mar 2022 14:20:28 +0000
Message-ID: <160343.c1072457453@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1072457453
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(https://github.com/NixOS/nixpkgs/pull/164705#issuecomment-1072453641) glib fails to build on darwin, looks like some patch no longer applies :see_no_evil: 

```
applying patch /nix/store/70m10wvzdavgbly9z02w81pv8nxpzmzs-darwin-compilation.patch
patching file gio/gdummyfile.c
Hunk #1 succeeded at 454 with fuzz 2.
Hunk #2 succeeded at 552 with fuzz 1.
applying patch /nix/store/h4bc108nc369j11l3dgcgv3scj4sbqpi-link-with-coreservices.patch
patching file meson.build
Hunk #1 FAILED at 742.
1 out of 1 hunk FAILED -- saving rejects to file meson.build.rej
error: builder for '/nix/store/5nm3dg7dnn5q5ij3gsmb3pfhd1r4jbv4-glib-2.71.3.drv' failed with exit code 1;
```

Edit: related change https://github.com/GNOME/glib/commit/2a4422b0f249db09e7e68d729ebdac561b80f9ce
