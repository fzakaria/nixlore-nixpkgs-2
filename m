From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 05 Oct 2021 07:12:41 +0000
Message-ID: <140545.c934131238@nixpkgs.nixlore.dev>
In-Reply-To: <140545@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#issuecomment-934131238
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fwupd: builds OK
* sssd: fails but its also failing in hydra staging... I have a in-progress update to switch it to the 2.x branch.
* systemd: builds OK
* gnome-shell: fails with meson error but the error is : ERROR: Program 'dot' not found...
* thunderbird: TODO

Checking now if gnome-shell fails in clean staging nixpkgs.
