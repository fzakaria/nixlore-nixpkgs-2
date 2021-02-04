From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aioinflux: init at 0.9.0
Date: Thu, 04 Feb 2021 10:30:02 +0000
Message-ID: <111849.r583238854@nixpkgs.nixlore.dev>
In-Reply-To: <111849@nixpkgs.nixlore.dev>
References: <111849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111849#pullrequestreview-583238854
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111875#issuecomment-773149664)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-111849/results/python38Packages.aioinflux/lib/python3.8/site-packages]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from aioinflux import InfluxDBClient
>>> client = InfluxDBClient(host='192.168.1.123', db='nixos', mode='blocking')
>>> client.ping()
{'Content-Type': 'application/json', 'Request-Id': '8df43c61-66d2-11eb-8001-2aee9ed82338', 'X-Influxdb-Build': 'OSS', 'X-Influxdb-Version': '1.8.4', 'X-Request-Id': '8df43c61-66d2-11eb-8001-2aee9ed82338', 'Date': 'Thu, 04 Feb 2021 10:20:07 GMT'}
[...]
```

Looks good to me.
