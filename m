From: "maxdeviant" <maxdeviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 12 Jul 2022 02:45:50 +0000
Message-ID: <179323.c1181251941@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1181251941
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking at Flatpak again and in [flathub/com.mojang.Minecraft#126](https://github.com/flathub/com.mojang.Minecraft/pull/126) they switch to a different version train (?) of the launcher.
> 
> I'm not totally sure what launcher this is, but it coincides with the `launcher-bootstrap` entry in the launcher metadata:

I think this might just be the launcher bootstrapper (which would download the launcher), so probably not what we want, since it won't be reproducible.
