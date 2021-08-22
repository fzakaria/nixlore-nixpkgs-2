From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 22 Aug 2021 11:09:03 +0000
Message-ID: <131618.c903251662@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-903251662
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be the following
> 
> ```
>                                           dhcpcd[877]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
> machine # [   14.331703] dhcpcd[877]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
> machine # [   14.341690] dhcpcd[877]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
> ```
> 
> perhaps not important at all.
> 
> In the confinement logs there is also the
> `systemd[906]: Failed to create directory at /var/empty/usr: Operation not permitted`
> (which seems to be the cause of the failure, or at least it's the last message that comes before the failure)
> 
> Feel free to ignore those if you think they can be skipped.

I acutally think this could be related. Do you have the time to look into this?
