From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: fix qtile check command
Date: Tue, 16 Nov 2021 12:15:36 +0000
Message-ID: <146029.c970213806@nixpkgs.nixlore.dev>
In-Reply-To: <146029@nixpkgs.nixlore.dev>
References: <146029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146029#issuecomment-970213806
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this new code, and now I get:

```
$ qtile check
checking qtile config file /home/amy/.config/qtile/config.py
error: failed mypy build.
config.pyi:4: error: Cannot find implementation or library stub for module named 'libqtile.config'
config.pyi:4: note: See https://mypy.readthedocs.io/en/latest/running_mypy.html#missing-imports
config.pyi:5: error: Cannot find implementation or library stub for module named 'libqtile.layout.base'
```
