From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 17 Aug 2021 10:55:59 +0000
Message-ID: <130380.c900195443@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-900195443
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak For https://github.com/elementary/camera/issues/181#issuecomment-900187640, `gst_all_1.gst-plugins-good` is already in [buildInputs of `elementary-camera`](https://github.com/NixOS/nixpkgs/blob/4de7e85cfa0453ca0fa9dc68ee40a161f36e3ba1/pkgs/desktops/pantheon/apps/elementary-camera/default.nix) and ~~I cannot reproduce this.~~ My bad, I blacklist some kernel modules by mistake and the camera stops working because of that, finally able to reproduce this now :-(
