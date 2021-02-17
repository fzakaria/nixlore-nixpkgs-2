From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Wed, 17 Feb 2021 18:57:44 +0000
Message-ID: <113222.c780776293@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#issuecomment-780776293
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed didn't see the `.../user/...` . I tried  `systemctl --user start deadd-notification-center.service` which  fails here
```
Feb 17 19:53:40 mcoudron systemd[1691]: Stopped Deadd Notification Center.
Feb 17 19:53:40 mcoudron systemd[1691]: Started Deadd Notification Center.
Feb 17 19:53:40 mcoudron deadd-notification-center[28885]: notificationDaemon started
Feb 17 19:53:40 mcoudron deadd-notification-center[28885]: deadd-notification-center: locale: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
Feb 17 19:53:40 mcoudron systemd[1691]: deadd-notification-center.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 19:53:40 mcoudron systemd[1691]: deadd-notification-center.service: Failed with result 'exit-code'.
```
wonder if the issue is linked with `locale`. Does it work on your side ?
