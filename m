From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Thu, 22 Jun 2023 11:10:30 +0000
Message-ID: <238990.c1602454508@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1602454508
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #239173 for the Python 3.11 issue on macOS.

I'm not sure about the solution for Python 3.10 on Linux, probably abort the build when there's `$out/${python3.sitePackages}/lib-dynload/*_failed.so`? Or just ask @vcunat to retrigger the build?

Anyway, the following days are [public holidays in Estonia](https://www.eesti.ee/en/republic-of-estonia/republic-of-estonia/national-public-and-school-holidays), and I'll be away from nixpkgs. Feel free to edit my PR or create a new one to close the issue.
