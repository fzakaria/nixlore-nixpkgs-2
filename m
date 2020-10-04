From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'environment.opt' (similar to 'environment.etc')
Date: Sun, 04 Oct 2020 20:22:37 +0000
Message-ID: <99574.c703310802@nixpkgs.nixlore.dev>
In-Reply-To: <99574@nixpkgs.nixlore.dev>
References: <99574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99574#issuecomment-703310802
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html

Very roughly something like this:
```
systemd.tmpfiles.rules = [
  "L+ /opt/jdk-or-whatever - - - - - - ${pkgs.jre}"
];
```
