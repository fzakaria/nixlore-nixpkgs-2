From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 07:42:27 +0000
Message-ID: <117081.c827390289@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827390289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the file-roller 3.39.1 commit to avoid conflict with 3.38.1 from
master. Could you please check if that version is okay?

On Tue, 27 Apr 2021, 08:35 dasj19, ***@***.***> wrote:

> @jtojnar <https://github.com/jtojnar> I tried a couple of things with
> file-roller:
>
>    1. Running xnn5k0i84b7003q3l5qa18fgvh1zrrll-file-roller-3.38.0 from
>    the unstable branch works well with that particular .zip file
>    2. If I install unzip it works well with the file-roller from gnome-40
>    branch
>    3. When running from console the following appears: (file-roller:6709):
>    GLib-GIO-CRITICAL **: 08:17:55.625: g_output_stream_write_all: assertion
>    'buffer != NULL' failed
>
> All of theese point findings point to a regression
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827351637>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEYYA652SOIZTBGJYOLDTKZLKDANCNFSM4ZQ7IUHA>
> .
>
