From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 20:02:44 +0000
Message-ID: <121226.c830349637@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830349637
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `phosh` in `services.xserver.displayManager.sessionPackages`, I can log in to phosh through GDM. So we should probably add that plus `services.xserver.desktopManager.gnome3.enable = true;`

I have `services.gnome3.core-shell.enable = true;` which I think is a saner default.
