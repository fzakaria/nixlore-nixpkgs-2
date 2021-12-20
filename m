From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Mon, 20 Dec 2021 08:40:22 +0000
Message-ID: <145824.c997712097@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-997712097
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I got an error in journalctl that may make sense:
```
$ journalctl -e | grep mtp
déc. 20 09:37:21 bestos dbus-daemon[6065]: [session uid=1000 pid=6065] Activating service name='org.kde.kmtpd5' requested by ':1.53' (uid=1000 pid=9441 comm="mtp.so [kdeinit5] mtp local:/run/user/1000/klaunch" label="kernel")
déc. 20 09:37:21 bestos dbus-daemon[6065]: [session uid=1000 pid=6065] Activated service 'org.kde.kmtpd5' failed: Failed to execute program org.kde.kmtpd5: No such file or directory
```
