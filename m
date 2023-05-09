From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `weechat-otr` fails on nixpkgs-unstable (Python 3.10)
Date: Tue, 09 May 2023 18:21:36 +0000
Message-ID: <229690.c1540661828@nixpkgs.nixlore.dev>
In-Reply-To: <229690@nixpkgs.nixlore.dev>
References: <229690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229690#issuecomment-1540661828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this syntax only valid in python2?
```
>>> 1111111l
  File "<stdin>", line 1
    1111111l
          ^
SyntaxError: invalid decimal literal
>>> 1111111L
  File "<stdin>", line 1
    1111111L
          ^
SyntaxError: invalid decimal literal
>>> 1111111
1111111
```
