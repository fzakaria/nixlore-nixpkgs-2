From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyside6: does not include pyside6-uic
Date: Fri, 12 Jan 2024 16:47:45 +0000
Message-ID: <258437.c1889632937@nixpkgs.nixlore.dev>
In-Reply-To: <258437@nixpkgs.nixlore.dev>
References: <258437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258437#issuecomment-1889632937
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @vegaelle! I've raised an issue for the PySide6 package not including these binaries; track it here #277849.

> However, `PySide6-Essentials` isn’t present in `nixpkgs`, so how did you actually manage to get these binaries running under NixOS?

I wrote a package for it myself. I've PRd it to `nixpkgs` but I build it locally for use currently; find it here: #269569.
