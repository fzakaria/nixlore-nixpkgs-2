From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Sun, 22 May 2022 15:39:25 +0000
Message-ID: <173439.c1133922172@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#issuecomment-1133922172
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python-ldap fixed in 4b6af00b8dc0c75be7cf7ab4550dc88148669cfb
- adtool is unmaintained upstream since 2017, broken package in aur, gentoo pins libldap<2.6
  I think we should mark it as broken.
