From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] more boost downgrades
Date: Mon, 20 Dec 2021 17:34:57 +0000
Message-ID: <151202.c998134849@nixpkgs.nixlore.dev>
In-Reply-To: <151202@nixpkgs.nixlore.dev>
References: <151202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151202#issuecomment-998134849
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fetched all logs of still-failing non-dependecy-failed `x86_64-linux` jobs from this recent evaluation https://hydra.nixos.org/eval/1732213, `grep`-ed with  `boost` and here's the result. I think most packages from this list also need pinning the version of `boost`.

56 lines
```
160462262-libpointmatcher.x86_64-linux.log
160468241-masari.x86_64-linux.log
160478816-libtorrent-rasterbar-1_1_x.x86_64-linux.log
160479753-monotone.x86_64-linux.log
160500363-arc_unpacker.x86_64-linux.log
160540402-swiften.x86_64-linux.log
160540480-pivxd.x86_64-linux.log
160564351-cpp-netlib.x86_64-linux.log
160579764-particl-core.x86_64-linux.log
160584032-nova-filters.x86_64-linux.log
160586177-powerdns.x86_64-linux.log
160588878-uhd3_5.x86_64-linux.log
160591233-namecoind.x86_64-linux.log
160596352-libbitcoin.x86_64-linux.log
161302024-ndn-tools.x86_64-linux.log
161303057-nfd.x86_64-linux.log
161446162-rethinkdb.x86_64-linux.log
161457339-litecoind.x86_64-linux.log
161459340-wt3.x86_64-linux.log
161459694-mozart2.x86_64-linux.log
161469148-librecad.x86_64-linux.log
161583675-ycmd.x86_64-linux.log
161639202-namecoin.x86_64-linux.log
161639682-emulationstation.x86_64-linux.log
161644472-python39Packages.graph-tool.x86_64-linux.log
161644527-opendungeons.x86_64-linux.log
161645143-litecoin.x86_64-linux.log
161646842-colobot.x86_64-linux.log
161648316-snapcast.x86_64-linux.log
161648981-foundationdb.x86_64-linux.log
161652078-gnuradio3_8Packages.gnuradio.x86_64-linux.log
161653351-python39Packages.imbalanced-learn.x86_64-linux.log
161654369-sourcetrail.x86_64-linux.log
161655798-dashpay.x86_64-linux.log
161657474-digikam.x86_64-linux.log
161658640-gnuradio3_8Minimal.x86_64-linux.log
161660600-freecad.x86_64-linux.log
161661659-opentoonz.x86_64-linux.log
161662191-sdrangel.x86_64-linux.log
161664993-pokerth-server.x86_64-linux.log
161665236-python39Packages.roboschool.x86_64-linux.log
161668133-python39Packages.scikit-survival.x86_64-linux.log
161669158-python38Packages.imbalanced-learn.x86_64-linux.log
161669524-foundationdb61.x86_64-linux.log
161673596-pokerth.x86_64-linux.log
161674671-python38Packages.graph-tool.x86_64-linux.log
161674815-python38Packages.roboschool.x86_64-linux.log
161675184-bombono.x86_64-linux.log
161679644-musikcube.x86_64-linux.log
161681221-gplates.x86_64-linux.log
161681328-mapnik.x86_64-linux.log
161681376-pivx.x86_64-linux.log
161685604-mirtk.x86_64-linux.log
161688486-slic3r.x86_64-linux.log
161690279-arrayfire.x86_64-linux.log
161693015-ethminer-free.x86_64-linux.log
```
