From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Mon, 17 Jan 2022 08:59:00 +0000
Message-ID: <154051.c1014282174@nixpkgs.nixlore.dev>
In-Reply-To: <154051@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#issuecomment-1014282174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I see what's going on here. I think the desktop file you're looking at comes from the PolyMC source repo and isn't the one from this package. Admittedly, I don't use desktop launchers and didn't test this myself which I should do in the future.
> 
> I'll take a look at this and open a PR this week to fix it.

Thank you, 
The desktop file in **/nix/store/0xn1rrlz6fj2cwjzfb3pqh4s3mig4q50-polymc-1.0.4/share/applications/org.polymc.PolyMC.desktop**

This is **github:PolyMC/program_info/org.polymc.PolyMC.desktop.in** file:
```console
...
Exec=@Launcher_APP_BINARY_NAME@
...
```
Maybe can't read "Launcher_APP_BINARY_NAME" , But i don't konw how to fix.
