From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `NIXOS_OZONE_WL` not working with 1Password
Date: Sun, 02 Apr 2023 10:37:25 +0000
Message-ID: <223929.c1493293725@nixpkgs.nixlore.dev>
In-Reply-To: <223929@nixpkgs.nixlore.dev>
References: <223929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223929#issuecomment-1493293725
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven’t run into that issue, the only thought that comes to mind would be are you using `programs._1password-gui.enable`?

That wasn't the issue but by accident I figured it out - this will happen if you have / or set the environment-variable `GTK_USE_PORTAL=1` like I had in my login-script as global-env.
