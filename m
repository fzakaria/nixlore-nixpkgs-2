From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 13:42:09 +0000
Message-ID: <140860.c986788401@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986788401
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `ps` and remove everything unrelated. The working `gnome-terminal` process is actually right next to `nautilus`.
```
    PID TTY      STAT   TIME COMMAND
      1 ?        Ss     0:01 systemd
   1919 ?        Ss     0:00 /nix/store/q0881awy50g4srnnwasci37y2jk5sf99-systemd-249.5/lib/systemd/systemd --user
  18365 ?        Sl     0:03  \_ /nix/store/y3fkiswnvbf8902kci42smzisdkz73jj-nautilus-41.1/bin/nautilus --gapplication-service
  18494 ?        Ssl    0:11  \_ /nix/store/rncrxjz8g2mxc26n5gkn86wgmwlbcxc9-gnome-terminal-3.42.1/libexec/gnome-terminal-server
  18513 pts/0    Ss     0:00      \_ bash
  18607 pts/0    S      0:00          \_ bash --rcfile /tmp/nix-shell-18607-0/rc
  20327 pts/0    R+     0:00              \_ ps axf
```
