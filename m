From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 23:47:26 +0000
Message-ID: <177924.c1159306959@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1159306959
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And disabled autorun, autologin and lightdm :

    # autorun = true;

    # autoLogin.enable = true;

    lightdm.enable = false;

    startx.enable = true;
      # otherwise (by instaling xorg.xinit) at least the keyboard does not work... :(

  Again ::: thank you for the service script... :)
