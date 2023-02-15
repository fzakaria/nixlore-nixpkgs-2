From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `graph-cli` crashes at runtime
Date: Wed, 15 Feb 2023 18:10:03 +0000
Message-ID: <215079.c1431798301@nixpkgs.nixlore.dev>
In-Reply-To: <215079@nixpkgs.nixlore.dev>
References: <215079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215079#issuecomment-1431798301
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""

try adding `qt5.wrapQtAppsHook` to `nativeBuildInputs`
