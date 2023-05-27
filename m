From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sddm-unstable
Date: Sat, 27 May 2023 15:37:58 +0000
Message-ID: <233965.c1565521077@nixpkgs.nixlore.dev>
In-Reply-To: <233965@nixpkgs.nixlore.dev>
References: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965#issuecomment-1565521077
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexjp why do you manually specify the compositor command?
I didn't need to modify anything in `sddm.conf` except for `DisplayServer=wayland`.

Also, I am wondering why you set `GreeterEnvironment=QT_WAYLAND_SHELL_INTEGRATION=layer-shell`. What does it do?
