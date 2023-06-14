From: "joaojacome" <joaojacome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Wed, 14 Jun 2023 13:40:53 +0000
Message-ID: <158947.c1591233276@nixpkgs.nixlore.dev>
In-Reply-To: <158947@nixpkgs.nixlore.dev>
References: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1591233276
X-GitHub-Login: joaojacome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Recently `vscode` has been pretty unstable on `wayland` for me, often crashing on startup with the same error (but not always?!). (Later there are also some related warnings (e.g. `wayland_surface.cc(149)] Server doesn't support zcr_alpha_compositing_v1.`), but I think these are not supposed to be fatal... )

Same happening here. I've no idea why vscode sometimes fails to find that lib.

--- UPDATE
on vscode, it doesn't look like not finding that lib is causing it to crash. When I run `code --verbose` the error is still there, but it doesn't crash.
