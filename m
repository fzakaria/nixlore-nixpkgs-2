From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator core dumped : Could not initialize GLX
Date: Sun, 10 Jan 2021 13:10:21 +0000
Message-ID: <101202.c757473859@nixpkgs.nixlore.dev>
In-Reply-To: <101202@nixpkgs.nixlore.dev>
References: <101202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101202#issuecomment-757473859
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the generic problem of openGL on non-nixos: https://github.com/guibou/nixGL

Indeed, I had the same problem with `freecad` and can reproduce described behaviour for `qtcreator`, and it works with `nixGL` (in my case `nixGLIntel qtcreator`)

I'd say it would be conducive to have automatic stubs installed that execute any openGL dependent apps with `nixGL` , but it doesn't appear so easy (see [this discussion](https://github.com/NixOS/nixpkgs/issues/9415))
