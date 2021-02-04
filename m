From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-fresh: 7.0.4.2 -> 7.1.0.3 & libreoffice-still: 6.3.5.2 -> 7.0.4.2
Date: Thu, 04 Feb 2021 13:47:54 +0000
Message-ID: <111887.c773314335@nixpkgs.nixlore.dev>
In-Reply-To: <111887@nixpkgs.nixlore.dev>
References: <111887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111887#issuecomment-773314335
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard, a full reboot fixed it. Likely a dbus thing.

~~@TredwellGit does this run for you currently? I tried enabling postgresql support and updating (using this PR rebased to master) and it doesn't run. I'm not sure if the postgresql support is the problem and I would like to avoid rebuliding.
[strace.log](https://github.com/NixOS/nixpkgs/files/5926092/strace.log)~~
~~Only the main "LibreOffice" application fails. The subapplications "Writer" ... all work (including Base)~~
