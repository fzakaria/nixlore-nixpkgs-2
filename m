From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/automysqlbackup: update references to renamed option
Date: Fri, 09 Jun 2023 15:02:30 +0000
Message-ID: <234687.c1584729653@nixpkgs.nixlore.dev>
In-Reply-To: <234687@nixpkgs.nixlore.dev>
References: <234687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234687#issuecomment-1584729653
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. It's saying:
```
machine # [    7.845958] automysqlbackup[1055]: # Testing for installed programs
machine # [    7.846801] automysqlbackup[1055]: pigz ... found.
machine # [    7.847455] automysqlbackup[1055]: mysql ... found.
machine # [    7.848164] automysqlbackup[1055]: mysqldump ... found.
machine # [    7.848837] automysqlbackup[1055]: # Parsing databases ... Note: Parsed config file /nix/store/nms83zfs6p6qci2fvfxcpzv9wpdiz6p6-automysqlbackup.conf.
machine # [    7.850399] automysqlbackup[1055]: Note: /etc/automysqlbackup/automysqlbackup.conf was not found - no global config file.
machine # [    7.851608] automysqlbackup[1055]: Error: The mysql server is empty, i.e. no databases found. Check if something is wrong. Exiting.
machine # [    7.853128] automysqlbackup[1007]: ###### WARNING ######
machine # [    7.853828] automysqlbackup[1007]: Errors reported during AutoMySQLBackup execution.. Backup failed
machine # [    7.854838] automysqlbackup[1007]: Error log below..
machine # [    7.855586] automysqlbackup[1056]: ERROR 1698 (28000): Access denied for user 'automysqlbackup'@'localhost'
machine # [    7.860120] systemd[1]: automysqlbackup.service: Main process exited, code=exited, status=1/FAILURE
machine # [    7.860990] systemd[1]: automysqlbackup.service: Failed with result 'exit-code'.
machine # [    7.862482] systemd[1]: automysqlbackup.service: Consumed 48ms CPU time, no IO, received 598B IP traffic, sent 569B IP traffic.
```
I thought we had fixed those in  #231190
