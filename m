From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 06:34:54 +0000
Message-ID: <117081.c827351637@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827351637
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I tried a couple of things with file-roller:
1. Running `xnn5k0i84b7003q3l5qa18fgvh1zrrll-file-roller-3.38.0` from the master branch works well with that particular .zip file
2. If I install `unzip` it works well with the file-roller from gnome-40 branch
3. When running from console the following appears: `(file-roller:6709): GLib-GIO-CRITICAL **: 08:17:55.625: g_output_stream_write_all: assertion 'buffer != NULL' failed`

All of these findings point to a regression
