From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Mon, 21 Feb 2022 18:40:14 +0000
Message-ID: <161196.c1047145879@nixpkgs.nixlore.dev>
In-Reply-To: <161196@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#issuecomment-1047145879
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this change:

```
# fix compilation on macOS
# https://github.com/nanodbc/nanodbc/issues/274
# remove after the next version update
postUnpack = ''
  mv VERSION VERSION.txt
'';
```
