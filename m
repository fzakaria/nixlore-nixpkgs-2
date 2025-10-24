From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg seems to override other gdk-pixbuf loaders
Date: Fri, 24 Oct 2025 03:47:23 +0000
Message-ID: <221017.c3440822075@nixpkgs.nixlore.dev>
In-Reply-To: <221017@nixpkgs.nixlore.dev>
References: <221017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221017#issuecomment-3440822075
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is what's causing mat2's tests to fail with
```
gi.repository.GLib.GError: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “./tests/data/clean.webp” (3)
```
in https://github.com/NixOS/nixpkgs/pull/455074.
If I remove librsvg from buildInputs the exact same tests fail with the same error messges.
