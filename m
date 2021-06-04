From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel NULL pointer dereference with 5.11.21+
Date: Fri, 04 Jun 2021 16:13:03 +0000
Message-ID: <124403.c854844187@nixpkgs.nixlore.dev>
In-Reply-To: <124403@nixpkgs.nixlore.dev>
References: <124403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124403#issuecomment-854844187
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually also having performance problems with 5.11.21 but no crashes. With 5.11 the udev-settle service takes 15 secs on startup and I have horrible input lag in GNOME on Wayland. Downgrading to 5.10.37 made it better (there is still some laggyness in XWayland windows but that might be unrelated).
