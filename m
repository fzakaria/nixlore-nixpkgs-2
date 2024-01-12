From: "vegaelle" <vegaelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyside6: does not include pyside6-uic
Date: Fri, 12 Jan 2024 16:40:19 +0000
Message-ID: <258437.c1889622581@nixpkgs.nixlore.dev>
In-Reply-To: <258437@nixpkgs.nixlore.dev>
References: <258437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258437#issuecomment-1889622581
X-GitHub-Login: vegaelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I’m seeing the same issue, `pyside6` isn’t shipped with any binary that normally comes with the `PySide6` python package (when installed via `pip`). And of course, when installed via `pip`, those binaries aren’t working under NixOS.

However, `PySide6-Essentials` isn’t present in `nixpkgs`, so how did you actually manage to get these binaries running under NixOS?
