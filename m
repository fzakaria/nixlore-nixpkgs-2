From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Mon, 09 Oct 2023 04:50:38 +0000
Message-ID: <251795.c1752343319@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1752343319
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 1.5.0, you'll need
```nix
nativeBuildInputs = [ pkg-config ];
buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes ];
```
