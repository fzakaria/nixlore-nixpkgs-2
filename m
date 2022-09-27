From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 16.3.2 -> 16.4
Date: Tue, 27 Sep 2022 13:33:24 +0000
Message-ID: <192657.c1259517021@nixpkgs.nixlore.dev>
In-Reply-To: <192657@nixpkgs.nixlore.dev>
References: <192657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192657#issuecomment-1259517021
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-192657]$ ./results/ddnet/bin/DDNet
2022-09-27 13:28:11 I engine: running on unix-linux-amd64
2022-09-27 13:28:11 I engine: arch is little endian
2022-09-27 13:28:11 I storage: couldn't open storage.cfg
2022-09-27 13:28:11 I storage: using standard paths
2022-09-27 13:28:11 I storage: added path '$USERDIR' ('/home/alice/.local/share/ddnet')
2022-09-27 13:28:11 I storage: added path '$DATADIR' ('/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data')
2022-09-27 13:28:11 I storage: added path '$CURRENTDIR' ('/home/alice/.cache/nixpkgs-review/pr-192657')
2022-09-27 13:28:11 I http: libcurl version 7.84.0 (compiled = 7.84.0)
2022-09-27 13:28:11 I console: executing 'settings_ddnet.cfg'
2022-09-27 13:28:11 I chatresp: No such command: --version.
2022-09-27 13:28:11 I client: starting...
2022-09-27 13:28:11 I sdl: SDL version 2.0.22 (compiled = 2.0.22)
2022-09-27 13:28:11 I gfx: Created Vulkan 1.0 context.
MESA-INTEL: warning: Performance support disabled, consider sysctl dev.i915.perf_stream_paranoid=0
2022-09-27 13:28:11 I vulkan: warning: requested presentation mode was not available. falling back to mailbox / fifo relaxed.
2022-09-27 13:28:11 I gfx: GPU vendor: INTEL
2022-09-27 13:28:11 I gfx: GPU renderer: Intel(R) UHD Graphics 630 (CML GT2)
2022-09-27 13:28:11 I gfx: GPU version: Vulkan 1.3.211 (driver: 22.1.7)
2022-09-27 13:28:11 I client/sound: sound init successful using audio driver 'alsa'
2022-09-27 13:28:11 I freetype: freetype version 2.12.1 (compiled = 2.12.1)
2022-09-27 13:28:11 I textrender: loaded font from '/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data/fonts/Icons.otf'
2022-09-27 13:28:11 I vulkan: warning: requested presentation mode was not available. falling back to mailbox / fifo relaxed.
2022-09-27 13:28:11 I joystick: No joysticks found
2022-09-27 13:28:11 I textrender: loaded font from '/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data/fonts/DejaVuSans.ttf'
2022-09-27 13:28:11 I textrender: loaded fallback font from '/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data/fonts/GlowSansJCompressed-Book.otf'
2022-09-27 13:28:11 I textrender: loaded fallback font from '/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data/fonts/SourceHanSansSC-Regular.otf'
2022-09-27 13:28:11 I textrender: default font set to '/nix/store/9sba0n743q6bjgv0d51qiikl968b4fli-ddnet-16.4/share/ddnet/data/fonts/DejaVuSans.ttf'
2022-09-27 13:28:11 I datafile: loading. filename='themes/autumn_day.map'
2022-09-27 13:28:11 I datafile: loading done. datafile='themes/autumn_day.map'
2022-09-27 13:28:11 I datafile: loading data index=14 size=31 uncompressed=9000
2022-09-27 13:28:11 I datafile: loading data index=7 size=79 uncompressed=152
2022-09-27 13:28:11 I datafile: loading data index=8 size=618 uncompressed=2432
2022-09-27 13:28:11 I datafile: loading data index=9 size=57 uncompressed=152
2022-09-27 13:28:11 I datafile: loading data index=10 size=109 uncompressed=304
2022-09-27 13:28:11 I datafile: loading data index=11 size=56 uncompressed=152
2022-09-27 13:28:11 I datafile: loading data index=12 size=156 uncompressed=304
2022-09-27 13:28:11 I datafile: loading data index=13 size=83 uncompressed=152
2022-09-27 13:28:11 I datafile: loading data index=15 size=133 uncompressed=304
2022-09-27 13:28:11 I datafile: loading data index=3 size=18 uncompressed=10
2022-09-27 13:28:11 I datafile: loading data index=4 size=18 uncompressed=10
2022-09-27 13:28:11 I datafile: loading data index=5 size=18 uncompressed=10
2022-09-27 13:28:11 I datafile: loading data index=6 size=12 uncompressed=4
2022-09-27 13:28:11 I vulkan: warning: requested presentation mode was not available. falling back to mailbox / fifo relaxed.
2022-09-27 13:28:11 I client: version 16.4 on linux amd64
2022-09-27 13:28:11 I http: fetching https://info.ddnet.org/info
2022-09-27 13:28:12 I serverbrowse_http: found master, url='https://master1.ddnet.org/ddnet/15/servers.json' time=776ms
2022-09-27 13:28:12 I http: https://master2.ddnet.org/ddnet/15/servers.json failed. libcurl error: The requested URL returned error: 404
2022-09-27 13:28:12 I http: https://master4.ddnet.org/ddnet/15/servers.json failed. libcurl error: Could not resolve host: master4.ddnet.org
2022-09-27 13:28:12 I http: https://master3.ddnet.org/ddnet/15/servers.json failed. libcurl error: Could not resolve host: master3.ddnet.org
2022-09-27 13:28:12 I serverbrowse_http: determined best master, url='https://master1.ddnet.org/ddnet/15/servers.json' time=776ms
2022-09-27 13:28:12 I http: fetching https://master1.ddnet.org/ddnet/15/servers.json
2022-09-27 13:28:13 I http: task done https://info.ddnet.org/info
2022-09-27 13:28:13 I http: task done https://master1.ddnet.org/ddnet/15/servers.json
2022-09-27 13:28:20 I client: disconnecting. reason='unknown'
```

looks good to me
