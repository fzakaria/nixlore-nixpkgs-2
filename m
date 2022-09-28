From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Xfce4-time-out-plugin
Date: Wed, 28 Sep 2022 12:37:29 +0000
Message-ID: <193299.c1260841953@nixpkgs.nixlore.dev>
In-Reply-To: <193299@nixpkgs.nixlore.dev>
References: <193299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193299#issuecomment-1260841953
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for now I'm using this derivation I created and it works

Can you try to create a pull request? Should be trivial since you already figured out how the derivation should look like.

Just add the derivation to the `pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix` file and add the reference to the newly created file to the `pkgs/desktops/xfce/default.nix` file.
