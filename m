From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove unzip where not needed
Date: Mon, 17 May 2021 02:29:22 +0000
Message-ID: <122580.r660511193@nixpkgs.nixlore.dev>
In-Reply-To: <122580@nixpkgs.nixlore.dev>
References: <122580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122580#pullrequestreview-660511193
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122580

9 packages marked as broken and skipped:
googleearth-pro jboss libsForQt512.soundkonverter monodevelop python38Packages.geopandas python38Packages.osmnx python39Packages.geopandas python39Packages.osmnx torchat

3 packages failed to build:
graalvm8 jvmci8 openmw-tes3mp

60 packages built:
atari800 blender btcpayserver crip debian-devscripts dotnetPackages.Nuget eventstore flacon foo2zjs fsharp41 gdal_2 git-fast-export github-runner herqq irrlicht jscoverage soundkonverter libsForQt512.herqq libsForQt514.herqq libsForQt514.soundkonverter mercurial_4 minetest minetestclient_4 minetestserver_4 minetestserver_5 msbuild mx mygui nbxplorer omnisharp-roslyn openexrid-unstable openfx openmw opentabletdriver openvdb openvino osu-lazer patool portmod prusa-slicer python-language-server python38Packages.cartopy python38Packages.fiona python38Packages.openvino python38Packages.python-simple-hipchat python38Packages.rasterio python39Packages.cartopy python39Packages.fiona python39Packages.openvino python39Packages.patool python39Packages.python-simple-hipchat python39Packages.rasterio ryujinx split2flac stuntrally super-slicer vorbisgain voxelands wasabibackend zpaq
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
