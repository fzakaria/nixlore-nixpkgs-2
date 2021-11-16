From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Tue, 16 Nov 2021 22:08:33 +0000
Message-ID: <139984.c970722391@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-970722391
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about

`modules/services/graphical` which would at least have a option that indicates that a gui is enabled, which will solve https://github.com/NixOS/nixpkgs/issues/139546

`modules/services/wayland/` where we would move the current wayland gui's like `modules/programs/sway.nix`

and keep `modules/services/xserver`
