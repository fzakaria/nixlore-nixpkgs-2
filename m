From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: 9.6.6 -> 11.0.0
Date: Mon, 28 Dec 2020 07:41:55 +0000
Message-ID: <107720.c751617625@nixpkgs.nixlore.dev>
In-Reply-To: <107720@nixpkgs.nixlore.dev>
References: <107720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107720#issuecomment-751617625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance I would say that the license is [AGPLv3](https://www.bacula.org/git/cgit.cgi/bacula/tree/bacula/LICENSE) and not GPL. 

```text
Bacula is licensed under the GNU Affero General Public License, version
3.0 as published by the Free Software Foundation, Inc. ("AGPLv3").
```

The upstream stream project also mentioned [BSD-2](https://www.bacula.org/git/cgit.cgi/bacula/tree/bacula/LICENSE#n72).

The Fedora RPM uses `AGPLv3 with exceptions` which seems to cover the BSD licensed parts.

I assume that by mentioning both licenses we are fine (sorry, not a licensing expert here).

```text
license = with licenses; [ agpl3Only bsd2 ];
```
