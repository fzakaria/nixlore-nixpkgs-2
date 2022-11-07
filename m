From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: broken on i686
Date: Mon, 07 Nov 2022 08:15:53 +0000
Message-ID: <153528.c1305235567@nixpkgs.nixlore.dev>
In-Reply-To: <153528@nixpkgs.nixlore.dev>
References: <153528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153528#issuecomment-1305235567
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk.overrideAttrs (attrs: { separateDebugInfo = false; })` works great for me. Should we add a `stdenv.is32bit` conditional for this derivation?
