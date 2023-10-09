From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vesktop / vencord-desktop
Date: Mon, 09 Oct 2023 12:53:41 +0000
Message-ID: <259297.c1752957816@nixpkgs.nixlore.dev>
In-Reply-To: <259297@nixpkgs.nixlore.dev>
References: <259297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259297#issuecomment-1752957816
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be fully finished yet, but for a cursory looks, they've added some things to be built in into their client:

> Vesktop (AppImage version)

![image](https://github.com/NixOS/nixpkgs/assets/26621899/da9d32b3-2e8e-49c8-a9f0-09c3e24347e9)

> (pkgs.discord.override { withVencord = true; })

![image](https://github.com/NixOS/nixpkgs/assets/26621899/fda1bf7f-80fc-4c21-8e08-41bfee1acf5a)

(Also, I've tried ArmCord as well, but apparently it's currently having some severe electron issue, which from my testing and many reports make it completely unusable right now -- though I'd assume that would be fixed eventually)
