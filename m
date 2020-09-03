From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: init at 1.0.1
Date: Thu, 03 Sep 2020 09:46:56 +0000
Message-ID: <96934.c686379081@nixpkgs.nixlore.dev>
In-Reply-To: <96934@nixpkgs.nixlore.dev>
References: <96934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96934#issuecomment-686379081
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM if it runs for you.

Tested on non-NixOS Linux (Ubuntu 18.04). `SIGABRT`s on startup due to libGL, `LD_LIBRARY_PATH`ing the system's libGL libraries works (afaik this is a known problem, see https://github.com/NixOS/nixpkgs/issues/9415). Not tested with any 3D model.
![image](https://user-images.githubusercontent.com/23431373/92099696-1e49df80-eddb-11ea-834c-c06527faaf6d.png)
