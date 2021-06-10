From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Thu, 10 Jun 2021 02:58:06 +0000
Message-ID: <126411.c858241333@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-858241333
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not specifically related but the two lines begining with the following in darwin stdenv
```
# Workaround for https://openradar.appspot.com/22671534 on 10.11.
```
are not required anymore. It was like the comment says a workaround for 10.11. I've tried on local and they can be safely removed.
If you would rather leave that to another PR, no worries.
