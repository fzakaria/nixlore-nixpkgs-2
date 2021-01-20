From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedcollections: 1.2.3 -> 2.1.0
Date: Wed, 20 Jan 2021 10:53:35 +0000
Message-ID: <110104.c763519423@nixpkgs.nixlore.dev>
In-Reply-To: <110104@nixpkgs.nixlore.dev>
References: <110104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110104#issuecomment-763519423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110104` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.google-music

26 packages built:

- appdaemon
- gdbgui
- google-music-scripts
- python37Packages.audio-metadata
- python37Packages.bidict
- python37Packages.flask-socketio
- python37Packages.google-music
- python37Packages.google-music-proto
- python37Packages.google-music-utils
- python37Packages.python-socketio
- python37Packages.sortedcollections
- python38Packages.audio-metadata
- python38Packages.bidict
- python38Packages.flask-socketio
- python38Packages.google-music
- python38Packages.google-music-proto
- python38Packages.google-music-utils
- python38Packages.python-socketio
- python38Packages.sortedcollections
- python39Packages.audio-metadata
- python39Packages.bidict
- python39Packages.flask-socketio
- python39Packages.google-music-proto
- python39Packages.google-music-utils
- python39Packages.python-socketio
- python39Packages.sortedcollections

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.bidict:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setuptools_scm < 4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.google-music:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'audio-metadata>=0.8,<0.9' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.bidict:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setuptools_scm < 4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.google-music:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'audio-metadata>=0.8,<0.9' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.bidict:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setuptools_scm < 4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
