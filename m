From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 26 Jun 2023 11:04:46 +0000
Message-ID: <236655.c1607226059@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1607226059
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo
> running this with xorg on gnome, i get the following error:

Are you on NixOS? Could you please provide the result of `env | grep QT_`? It seems QT failed to load some plugins.
I tried `WAYLAND_DISPLAY= prismlauncher` to force Xwayland and it works fine.
