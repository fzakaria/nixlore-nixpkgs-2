From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Wed, 13 Sep 2023 08:20:12 +0000
Message-ID: <254798.c1717165705@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1717165705
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `oculante`, `gst_all_1.gst-plugins-rs` vendor libwebp via the rust crate libwebp-sys2

Ugh, and good luck finding all the things that end up transitively depending on that crate I guess. https://github.com/qnighy/libwebp-sys2-rs/pull/21 I suggested they file a GHSA so dependabot can go and do its thing, but it might still take a while to trickle down through dependents.

Anyway, libwebp-sys2 version 0.1.8 looks like it's fixed.
