From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord (ordinary) with openasar doesn't work
Date: Tue, 03 Jan 2023 19:24:25 +0000
Message-ID: <208749.c1370141941@nixpkgs.nixlore.dev>
In-Reply-To: <208749@nixpkgs.nixlore.dev>
References: <208749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208749#issuecomment-1370141941
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure if it's a Nix problem, it might just be that Discord updated and changed things which separately broke OpenAsar.
> 
> I'm sure it is

then have you confirmed that it does not replicate with https://github.com/GooseMod/OpenAsar/wiki/Install-Guide ?


does discord_desktop_core contain these 3 files?
```
$ ls .config/discord/0.0.22/modules/discord_desktop_core
core.asar  index.js  package.json
```
