From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Wed, 04 May 2022 22:39:04 +0000
Message-ID: <171274.c1117999037@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1117999037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [history](https://gitlab.gnome.org/GNOME/gstreamermm/-/commits/master), we would only need four `fetchpatch` invocation:

- https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425.patch
- https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/20090e4db48fa30e193be2637e881add4cb6d3d4.patch
- https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/3f5fe44d45f4c2cefd0731bbd874a9bc9ae2dc5c.patch
- https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/4d1efb14d2e99b7525f222a561bb1eb9f4576026.patch

**Edit:** actually, except for the build fix, they all require re-generating the bindings anyway.
