From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 23:30:09 +0000
Message-ID: <160145.c1040903197@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040903197
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ systemctl --user status 3370
● app-org.kde.konsole-18bf8b4358014e47bb34c9f29fafe9da.scope - Konsola - Terminal
     Loaded: loaded (/run/current-system/sw/share/applications/org.kde.konsole.desktop; transient)
  Transient: yes
     Active: active (running) since Tue 2022-02-15 11:38:34 CET; 12h ago
      Tasks: 18 (limit: 36007)
     Memory: 2.0G
        CPU: 1min 667ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-18bf8b4358014e47bb34c9f29fafe9da.scope
             ├─ 3167 /run/current-system/sw/bin/konsole
             ├─ 3370 /run/current-system/sw/bin/dbus-daemon --syslog --fork --print-pid 5 --print-address 7 --session
             ├─ 3638 /run/current-system/sw/bin/bash
             ├─74895 systemctl --user status 3370
             └─74896 less

lut 15 12:09:39 obikawa-acer sudo[6916]:    marek : TTY=pts/1 ; PWD=/home/marek/Git/system ; USER=root ; COMMAND=/run/current-system/sw/bin/nice -n 19 nixos-rebu>
lut 15 12:09:39 obikawa-acer sudo[6916]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
lut 15 12:09:42 obikawa-acer sudo[6916]: pam_unix(sudo:session): session closed for user root
lut 15 12:11:17 obikawa-acer sudo[7128]:    marek : TTY=pts/1 ; PWD=/home/marek/Git/system ; USER=root ; COMMAND=/run/current-system/sw/bin/nice -n 19 nixos-rebu>
lut 15 12:11:17 obikawa-acer sudo[7128]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
lut 15 12:11:50 obikawa-acer sudo[7128]: pam_unix(sudo:session): session closed for user root
lut 15 23:41:38 obikawa-acer sudo[70345]: pam_unix(sudo:auth): authentication failure; logname= uid=1000 euid=0 tty=/dev/pts/1 ruser=marek rhost=  user=marek
lut 15 23:41:42 obikawa-acer sudo[70345]:    marek : TTY=pts/1 ; PWD=/home/marek/Git/system ; USER=root ; COMMAND=/run/current-system/sw/bin/cpupower frequency-s>
lut 15 23:41:42 obikawa-acer sudo[70345]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
lut 15 23:41:42 obikawa-acer sudo[70345]: pam_unix(sudo:session): session closed for user root
```

No `~/.config/systemd/` directory.
