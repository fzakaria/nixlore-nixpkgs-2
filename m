From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libadwaita: unstable-2021-05-01 -> 1.0.0-alpha.1
Date: Fri, 28 May 2021 14:04:27 +0000
Message-ID: <124752.c850442721@nixpkgs.nixlore.dev>
In-Reply-To: <124752@nixpkgs.nixlore.dev>
References: <124752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124752#issuecomment-850442721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks authenticator (and broke mousai but that was quickly fixed):
```
(authenticator:2527907): GLib-GObject-WARNING **: 16:03:54.065: specified class size for type 'UrlRow' is smaller than the parent type's 'AdwActionRow' class size

(authenticator:2527907): GLib-GObject-WARNING **: 16:03:54.065: cannot add private field to invalid (non-instantiatable) type '<invalid>'
thread 'main' panicked at 'assertion failed: type_.is_valid()', src/widgets/url_row.rs:17:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
