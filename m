From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2019-07-14 -> unstable-2021-01-19
Date: Mon, 01 Feb 2021 11:55:35 +0000
Message-ID: <110027.c770802148@nixpkgs.nixlore.dev>
In-Reply-To: <110027@nixpkgs.nixlore.dev>
References: <110027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110027#issuecomment-770802148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the `inconsolata` package:

```
[pbb@regolith:~/proj/nixpkgs]$ l old/share/fonts/truetype/inconsolata/
Permissions Size User Date Modified Name
.r--r--r--  108k root  1 Jan  1970  Inconsolata-Bold.ttf
.r--r--r--   95k root  1 Jan  1970  Inconsolata-Regular.ttf

[pbb@regolith:~/proj/nixpkgs]$ l new/share/fonts/truetype/inconsolata/
Permissions Size User Date Modified Name
.r--r--r--  347k root  1 Jan  1970  Inconsolata[wdth,wght].ttf

[pbb@regolith:~/proj/nixpkgs]$
```
