From: "BrianTipton1" <BrianTipton1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Wayland not launching with Mesa 23
Date: Mon, 27 Mar 2023 22:15:33 +0000
Message-ID: <223331.c1485931046@nixpkgs.nixlore.dev>
In-Reply-To: <223331@nixpkgs.nixlore.dev>
References: <223331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223331#issuecomment-1485931046
X-GitHub-Login: BrianTipton1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was facing the same issues, set my flake input to a local copy of nixpkgs. Changed all the `mesa` dependencies in `plasma-5` to `mesa_23` and fixed the issue for me.
