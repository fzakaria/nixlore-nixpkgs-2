From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 10:05:16 +0000
Message-ID: <238386.c2366518992@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2366518992
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  No it is not

2. Yes it is


```
./result/bin/flatpak enter $(pidof /app/lib/kodi/kodi.bin) bash
bash-5.2$ set |grep -i foo
FOO_BAR=bar
bash-5.2$ ls /etc/profile
ls: cannot access '/etc/profile': No such file or directory
bash-5.2$ set |grep -i foo
FOO_BAR=bar

```
