From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: 1.15.0 -> 1.16.0
Date: Tue, 23 Feb 2021 09:05:04 +0000
Message-ID: <114085.r596116817@nixpkgs.nixlore.dev>
In-Reply-To: <114085@nixpkgs.nixlore.dev>
References: <114085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114085#pullrequestreview-596116817
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114085#issuecomment-784018929)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-114085/results/python38Packages.pynmea2/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pynmea2
>>> msg = pynmea2.parse("$GPGGA,184353.07,1929.045,S,02410.506,E,1,04,2.6,100.00,M,-33.9,M,,0000*6D")
>>> msg
<GGA(timestamp=datetime.time(18, 43, 53, 70000), lat='1929.045', lat_dir='S', lon='02410.506', lon_dir='E', 
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
