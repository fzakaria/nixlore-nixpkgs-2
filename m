From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Thu, 18 Mar 2021 02:12:06 +0000
Message-ID: <116493.c801562803@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#issuecomment-801562803
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Future work:
- create `kodi` maintainers team and apply to packages
- `inputstream-adaptive.meta.license = [ gpl2Only ];`
- `peripheral.joystick.meta.license = [ gpl2Only ];`
- `kodi-platform.meta.license` ... presumably the same as `kodi`
- `pdfreader.meta.license = [ gpl2Plus ];`
- `pvr-hdhomerun.meta.license = [ gpl2Only ];`
- `pvr-hts.meta.license = [ gpl2Only ];`
- `peripheral.steamcontroller.meta.license = [ gpl2Only ];`
- `steam-launcher.meta.license = [ gpl2Only ];`
- `svtplay.meta.license = [ gpl3Plus ];`
- code formatting on a number of files as mentioned by @SuperSandro2000
- rename some packages so naming is consistent? (I think having a `.` in the `pname` is probably undesirable, also see `controllers.*`)
- make sure @r-ryantm updates packages in `kodi.packages.` automatically and investigate if not
- "properly" (according to upstream) package `kodi`, `kodi-x11`, `kodi-wayland`, and `kodi-gbm`
  - `kodi` should build with `x11Support`, `waylandSupport`, and `gbmSupport`
  - `kodi-x11`, `kodi-wayland`, and `kodi-gbm` should **only** build with the respective options

I'll create a PR (or PRs) to cover the above once this is merged.
