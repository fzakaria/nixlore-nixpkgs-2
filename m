From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeamSpeak3 plugins
Date: Sun, 21 Nov 2021 22:04:03 +0000
Message-ID: <146932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146932
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I've finally fully switched to Linux for gaming (NixOS of course!) and need to be able to talk to my mates. TS3 is packaged already (huge thanks!) but I've noticed that many plugins don't offer Linux versions.  
They need to be natively compiled against the [TS3 plugin sdk](https://github.com/TeamSpeak-Systems/ts3client-pluginsdk/) and, looking at AUR packaging scripts for a few plugins, installed into `/opt/teamspeak3/plugins/`. (We have to figure out how to do that without an FHS path of course.)

Popular plugins include:

* MassMover ([upstream](https://forum.teamspeak.com/threads/129129-TS3MassMover-TS3-Client-Plugin-to-move-clients), [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=teamspeak3-massmover))
* CrossTalk ([upstream](https://github.com/thorwe/CrossTalk))

AUR package for the plugin SDK: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=teamspeak3-pluginsdk

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146932
