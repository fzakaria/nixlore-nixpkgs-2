From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.2.5 -> 0.3.1
Date: Wed, 23 Aug 2023 13:25:47 +0000
Message-ID: <250565.c1689962877@nixpkgs.nixlore.dev>
In-Reply-To: <250565@nixpkgs.nixlore.dev>
References: <250565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250565#issuecomment-1689962877
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, and dmidecode too (and remove the sed)

```sh
sed -i 's|cmd.arg("dmidecode")|cmd.arg("${dmidecode}/bin/dmidecode")|g' src/sys_info_v2/mem_info.rs
```
