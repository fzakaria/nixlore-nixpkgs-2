From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2021-44228 (Apache log4j) tracking issue
Date: Tue, 14 Dec 2021 23:45:37 +0000
Message-ID: <150288.c994144398@nixpkgs.nixlore.dev>
In-Reply-To: <150288@nixpkgs.nixlore.dev>
References: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288#issuecomment-994144398
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the Log4J maintainers have made additional releases (2.16.0 and 2.12.2) which are now [listed](https://logging.apache.org/log4j/2.x/) as the fix for CVE-2021-44228 (instead of 2.15).

It fixes a (less severe) denial of service (CVE-2021-45046) and disables JNDI by default.

Most downstream consumers will probably make yet another release...
