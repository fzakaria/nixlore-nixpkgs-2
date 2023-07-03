From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Mon, 03 Jul 2023 15:28:55 +0000
Message-ID: <238416.c1618662374@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1618662374
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm this, I'm on sway, amdgpu, nixos-unstable ([645ff62](https://github.com/NixOS/nixpkgs/commit/645ff62e09d294a30de823cb568e9c6d68e92606) to be exact) and also had this issue. Using `(element-desktop.override {electron = electron_24;})` fixed it for me, so it's highly likely to be related to Electron itself.
