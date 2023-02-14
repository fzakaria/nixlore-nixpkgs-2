From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: fix build
Date: Tue, 14 Feb 2023 21:12:55 +0000
Message-ID: <216344.r1298440212@nixpkgs.nixlore.dev>
In-Reply-To: <216344@nixpkgs.nixlore.dev>
References: <216344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216344#pullrequestreview-1298440212
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, something seems not right here:

```
$ tree result/etc/ModemManager/

result/etc/ModemManager/
├── connection.d
└── fcc-unlock.d
```
