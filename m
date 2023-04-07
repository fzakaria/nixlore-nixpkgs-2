From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Fri, 07 Apr 2023 16:05:04 +0000
Message-ID: <225175.c1500420504@nixpkgs.nixlore.dev>
In-Reply-To: <225175@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#issuecomment-1500420504
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently only works if you run do `steam-run sleek`. If you don't do that it doesn't even tell you what the problem is.

```console
$ ./result/bin/sleek
```
^ no output

```console
$ ./result/bin/.sleek-wrapped
zsh: no such file or directory: ./result/bin/.sleek-wrapped
```
