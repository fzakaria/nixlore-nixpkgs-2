From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hedgedoc: StateDirectory= path is absolute, ignoring
Date: Mon, 19 Dec 2022 21:07:45 +0000
Message-ID: <198250.c1358366158@nixpkgs.nixlore.dev>
In-Reply-To: <198250@nixpkgs.nixlore.dev>
References: <198250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198250#issuecomment-1358366158
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if the `StateDirectory` should be an array...

Generally, systemd supports it: https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=

```
These options take a whitespace-separated list of directory names. [...]
```
