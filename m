From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant dependencies
Date: Wed, 03 Feb 2021 08:30:42 +0000
Message-ID: <111661.c772330097@nixpkgs.nixlore.dev>
In-Reply-To: <111661@nixpkgs.nixlore.dev>
References: <111661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111661#issuecomment-772330097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111661` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- poezio
- python37Packages.bellows
- python37Packages.bt_proximity
- python37Packages.poezio
- python38Packages.bellows
- python38Packages.bt_proximity
- python38Packages.poezio
- python39Packages.bellows
- python39Packages.bt_proximity
- python39Packages.poezio

  1 package failed to build and already failed to build on hydra master:

- ntfy: log https://termbin.com/jddr <https://termbin.com/jddr>

30 packages built:

- home-assistant
- mpdris2
- octoprint
- python37Packages.emoji
- python37Packages.fixerio
- python37Packages.influxdb-client
- python37Packages.libsoundtouch
- python37Packages.mpd2
- python37Packages.pysonos
- python37Packages.pywilight
- python37Packages.xknx
- python38Packages.brother
- python38Packages.emoji
- python38Packages.fixerio
- python38Packages.influxdb-client
- python38Packages.libsoundtouch
- python38Packages.mpd2
- python38Packages.pysonos
- python38Packages.pywilight
- python38Packages.xknx
- python39Packages.brother
- python39Packages.emoji
- python39Packages.fixerio
- python39Packages.influxdb-client
- python39Packages.libsoundtouch
- python39Packages.mpd2
- python39Packages.pywilight
- python39Packages.xknx
- rofi-mpd
- terraform-compliance

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.fixerio:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'requests==2.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.fixerio:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'requests==2.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.fixerio:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'requests==2.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
