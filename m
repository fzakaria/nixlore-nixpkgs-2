From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `graph-cli` crashes at runtime
Date: Sun, 26 Feb 2023 17:34:30 +0000
Message-ID: <215079.c1445416129@nixpkgs.nixlore.dev>
In-Reply-To: <215079@nixpkgs.nixlore.dev>
References: <215079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215079#issuecomment-1445416129
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try adding qt5.wrapQtAppsHook to nativeBuildInputs

@milahu I just tried and I still get the exact output as @kilianar (except I don't have the Wayland error):

> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
