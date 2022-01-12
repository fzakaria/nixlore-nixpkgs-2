From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Wed, 12 Jan 2022 20:40:57 +0000
Message-ID: <154796.c1011433958@nixpkgs.nixlore.dev>
In-Reply-To: <154796@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#issuecomment-1011433958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, also reword the commit. 
- The first line functions like a short title, and so it should be `xiphos: 4.1.0 -> 4.2.1`
- If there is anything worth of mention to be written, leave a blank line above the title and start writing
- This does not merely removes enchant1 dependency, rather effectively upgrades the dependency.

So, the commit message should be something like

```
xiphos: 4.1.0 -> 4.2.1

- Changes build system from waf to cmake
- Upgrades to enchant-2
- New dependency: libsoup
```
