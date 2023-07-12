From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:46:54 +0000
Message-ID: <210565.c1631690239@nixpkgs.nixlore.dev>
In-Reply-To: <210565@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#issuecomment-1631690239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ poetry audit -C pkgs/servers/irrd
# poetry audit report
Loading...
Scanning 53 packages...

  • hiredis     installed 2.0.0   affected <2.1.0            CVE CVE-2021-32765
  • pydantic    installed 1.8.2   affected <1.10.2           CVE CVE-2020-10735
  • redis       installed 3.5.3   affected <4.3.6            CVE CVE-2023-28858
  • redis       installed 3.5.3   affected <4.4.4            CVE CVE-2023-28859
  • requests    installed 2.26.0  affected >=2.3.0,<2.31.0   CVE CVE-2023-32681
  • sqlalchemy  installed 1.3.24  affected <2.0.0b1          CVE PVE-2022-51668
  • starlette   installed 0.14.2  affected >=0.13.5,<0.27.0  CVE CVE-2023-29159
  • starlette   installed 0.14.2  affected <0.25.0           CVE CVE-2023-30798
  • ujson       installed 4.1.0   affected <5.4.0            CVE CVE-2022-31117
  • ujson       installed 4.1.0   affected <5.4.0            CVE CVE-2022-31116
  • ujson       installed 4.1.0   affected <=5.1.0           CVE CVE-2021-45958
  • wheel       installed 0.37.0  affected <0.38.1           CVE CVE-2022-40898

12 vulnerabilities found in 8 packages
```
