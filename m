From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: 0.5.16 -> 0.5.17
Date: Fri, 17 Mar 2023 05:53:56 +0000
Message-ID: <221519.c1473172669@nixpkgs.nixlore.dev>
In-Reply-To: <221519@nixpkgs.nixlore.dev>
References: <221519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221519#issuecomment-1473172669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ rnote
> (rnote:57955): GLib-GIO-ERROR **: 23:39:36.894: Settings schema 'com.github.flxzt.rnote' is not installed
> Trace/BPT trap: 5
> ```

Accoding to https://github.com/flxzt/rnote/blob/7e17354f7c0e0d54cb090ee0cea02be1ce670e2d/misc/building/rnote-macos-build.md#building-and-installing-the-project you have to set `$GSETTINGS_SCHEMA_DIR` manually. But I doubt that's the case for other Gtk apps on macOS.
I also noticed that, unlike on Linux, `$out/share/gsettings-schemas/rnote-0.5.17/glib-2.0/schemas/gschemas.compiled` doesn't exist for the Darwin build.
