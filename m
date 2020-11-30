From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: 18.9 -> 19.0
Date: Mon, 30 Nov 2020 22:41:22 +0000
Message-ID: <105417.c736099443@nixpkgs.nixlore.dev>
In-Reply-To: <105417@nixpkgs.nixlore.dev>
References: <105417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105417#issuecomment-736099443
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A list of things I plan to test and confirm work:
- [x] watching a video
- [x] nfs shares
- [ ] `libcec` functionality
- [ ] various `kodiPlugins`
  - [x] `kodiPlugins.inputstream-adaptive`
  - [x] `kodiPlugins.joystick`
  - [x] `kodiPlugins.vfs-sftp`
- [ ] various 3rd party plugins work
  - [ ] subtitles
  - [x] netflix plugin works
  - [x] disney plus plugin works
  - [ ] skins
- [x] x11 support
- more to come...

`kodiPlugins` failing to build, requiring a fix:
- [x] `steam-controller`
- [x] `pvr-hts`
- [x] `pvr-hdhomerun`
- [x] `pvr-iptvsimple`
- [x] `inputstream-adaptive`

`kodiPlugins` requiring `python3` compatibility changes/fixes:
- [ ] `advanced-launcher` - this plugin is years old, unlikely we'll see a fix
- [ ] `advanced-emulator-launcher` - maybe `kodi` has this functionality already builtin these days via `retroarch` :thinking: 
- [ ] `hyper-launcher`
- [ ] `simpleplugin` - abandoned upstream
- [x] `svtplay` - [upstream issue](https://github.com/nilzen/xbmc-svtplay/issues/263)
- [ ] `pdfreader`
- [ ] `yatp` - abandoned upstream
