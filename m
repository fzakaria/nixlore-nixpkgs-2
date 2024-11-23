From: "Avanatiker" <Avanatiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sat, 23 Nov 2024 23:03:16 +0000
Message-ID: <103746.c2495681673@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-2495681673
X-GitHub-Login: Avanatiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue but for Plasma 6
> 
> ```
> # Login SDDM
>   services.displayManager = {
>     sddm.enable = true;
>     autoLogin.enable = true;
>     autoLogin.user = "myname";
>   };
> ```
> 
> wasnt logging me into the session. It seems so that your hack with:
> 
> ```
> systemd.services."getty@tty1".enable = false;
> systemd.services."autovt@tty1".enable = false;
> ```
> 
> seems to work for Plasma 6 setups aswell.

 @jtojnar maybe update the title and tags because this is out of scope of GNOME
