From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `path:` or `file:` flake URLs containing whitespace do not work
Date: Sun, 27 Nov 2022 20:20:02 +0000
Message-ID: <171821.c1328331834@nixpkgs.nixlore.dev>
In-Reply-To: <171821@nixpkgs.nixlore.dev>
References: <171821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171821#issuecomment-1328331834
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also doesn't work with Cyrillic:
```sh
error: 'file:///home/lev145/Проекты/Lunohod-joystick' is not a valid URL
```

Works:
```sh
error: 'file:///home/lev145/Projects/Lunohod-joystick' is not a valid URL
```
