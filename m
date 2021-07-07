From: "jspricke" <jspricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Wed, 07 Jul 2021 15:15:45 +0000
Message-ID: <129491.c875691837@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-875691837
X-GitHub-Login: jspricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikepurvis the hugin in Debian is version 2020.0.0 and uses pkg-config and gets `-llz4` from there:
```
-- checking for module 'flann'
--   found flann, version 1.9.1
-- flann library found
...
../../celeste/libceleste.so.0.0 -llz4 -lflann -lflann_cpp ../../hugin_base/libhuginbase.so.0.0 /usr/lib/x86_64-linux-gnu/libX11.so
```
https://buildd.debian.org/status/fetch.php?pkg=hugin&arch=amd64&ver=2020.0.0%2Bdfsg-2&stamp=1609245416&raw=0
