From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] chromium: 89.0.4389.90 -> 89.0.4389.114
Date: Thu, 01 Apr 2021 19:28:39 +0000
Message-ID: <118246.c812122980@nixpkgs.nixlore.dev>
In-Reply-To: <118246@nixpkgs.nixlore.dev>
References: <118246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118246#issuecomment-812122980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so.

```
# df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs         13G     0   13G   0% /dev
tmpfs           126G     0  126G   0% /dev/shm
tmpfs            63G   17M   63G   1% /run
tmpfs           126G  456K  126G   1% /run/wrappers
/dev/dm-0       1.1T  214G  800G  22% /
tmpfs           4.0M     0  4.0M   0% /sys/fs/cgroup
tmpfs            26G     0   26G   0% /run/user/1000
tmpfs            26G     0   26G   0% /run/user/0

# df -i
Filesystem       Inodes   IUsed    IFree IUse% Mounted on
devtmpfs       33009691     612 33009079    1% /dev
tmpfs          33011500       1 33011499    1% /dev/shm
tmpfs          33011500    4211 33007289    1% /run
tmpfs          33011500      41 33011459    1% /run/wrappers
/dev/dm-0      70385664 2827936 67557728    5% /
tmpfs              1024      18     1006    2% /sys/fs/cgroup
tmpfs           6602300      12  6602288    1% /run/user/1000
tmpfs           6602300      14  6602286    1% /run/user/0

# free -g
              total        used        free      shared  buff/cache   available
Mem:            251           1          97           0         152         247
Swap:             0           0           0

```
