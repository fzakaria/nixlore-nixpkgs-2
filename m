From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: 0.5.4.14 -> 0.5.4.15
Date: Mon, 30 Nov 2020 18:35:54 +0000
Message-ID: <92630.c735965496@nixpkgs.nixlore.dev>
In-Reply-To: <92630@nixpkgs.nixlore.dev>
References: <92630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92630#issuecomment-735965496
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo can you retest this?

From my project repository, I have checked out a new branch and tested this change. It still fails when trying to open an archive:

```
$ result/bin/xarchiver

(xarchiver:16584): GLib-GIO-ERROR **: 15:33:24.817: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap (core dumped)
```
