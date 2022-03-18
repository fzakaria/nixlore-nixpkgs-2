From: "hilaolu" <hilaolu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-edge init at 98.0.1108.56
Date: Fri, 18 Mar 2022 15:33:05 +0000
Message-ID: <161064.c1072525287@nixpkgs.nixlore.dev>
In-Reply-To: <161064@nixpkgs.nixlore.dev>
References: <161064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161064#issuecomment-1072525287
X-GitHub-Login: hilaolu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated edge to 99.0.1150.46 via update.sh. But It doesn't work with wayland ozone.
```
microsoft-edge-stable  --enable-features=UseOzonePlatform --ozone-platform=wayland

[15885:15885:0318/225911.457140:ERROR:wayland_connection.cc(138)] Failed to load wayland client libraries.
[15885:15885:0318/225911.457171:ERROR:ozone_platform_wayland.cc(226)] Failed to initialize Wayland platform
[15885:15885:0318/225911.457175:ERROR:env.cc(225)] The platform failed to initialize.  Exiting.
```
Chromium 99.0.4844.51 works well under same args in my system(NixOS 21.11).
