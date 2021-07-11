From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon applets
Date: Sun, 11 Jul 2021 19:10:14 +0000
Message-ID: <129963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129963
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
In cinnamon you can add applets to your Panel, like this:
![2021-07-11_20-48](https://user-images.githubusercontent.com/87267596/125206824-6fdbba00-e289-11eb-825a-bb5d75b6bc22.png)
Cinnamon has its own Applet manager:
![2021-07-11_20-50](https://user-images.githubusercontent.com/87267596/125206856-96015a00-e289-11eb-994f-0aa0eb204529.png)
Which installs Applets from https://cinnamon-spices.linuxmint.com/applets/popular git repo: https://github.com/linuxmint/cinnamon-spices-applets

Some Applets work, some require other packages to be installed.
I have a problem with the System Monitor: https://cinnamon-spices.linuxmint.com/applets/view/88
It cant find Gtop: https://github.com/linuxmint/cinnamon-spices-applets/blob/8c42fc0e080e17a609e48ac52316321835ae02e6/sysmonitor%40orcus/files/sysmonitor%40orcus/3.2/applet.js#L86
https://github.com/linuxmint/cinnamon-spices-applets/blob/master/sysmonitor%40orcus/files/sysmonitor%40orcus/3.2/init.js#L6
I already installed nix-env -iA nixos.libgtop but the applet still doesnt work, this is the error thats printed to the console, if I `cinnamon --replace`
```
Cjs-Message: 21:12:27.611: JS LOG: [LookingGlass/info] Requiring GTop, version none: Typelib file for namespace 'GTop' (any version) not found
Cjs-Message: 21:12:27.612: JS LOG: [LookingGlass/trace] 
<----------------
anonymous@/home/linux/.local/share/cinnamon/applets/sysmonitor@orcus/3.2/init.js:8:5
createExports@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:219:11
requireModule@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:281:16
require@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:222:24
anonymous@/home/linux/.local/share/cinnamon/applets/sysmonitor@orcus/3.2/providers.js:6:23
createExports@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:219:11
requireModule@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:281:16
require@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:222:24
anonymous@/home/linux/.local/share/cinnamon/applets/sysmonitor@orcus/3.2/applet.js:35:17
createExports@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:219:11
requireModule/</<@/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/js/misc/fileUtils.js:291:25
---------------->

```
**Metadata**

* homepage URL: https://cinnamon-spices.linuxmint.com/applets/popular
* source URL: https://github.com/linuxmint/cinnamon-spices-applets
* license: I didnt found any
* platforms: linux,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129963
