From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix mailto-vulnerability
Date: Sun, 29 Nov 2020 12:23:04 +0000
Message-ID: <95758.c735385468@nixpkgs.nixlore.dev>
In-Reply-To: <95758@nixpkgs.nixlore.dev>
References: <95758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95758#issuecomment-735385468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it break the `--attach` flag:

```console.
$ xdg-email [--utf8] [--cc address] [--bcc address] [--subject text] [--body text
] [--attach file] [ mailto-uri | address(es) ]
```
