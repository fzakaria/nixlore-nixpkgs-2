From: "GabTheBab" <GabTheBab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Fri, 14 Jun 2024 06:49:15 +0000
Message-ID: <158368.c2167341296@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2167341296
X-GitHub-Login: GabTheBab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```.r--r--r-- 283k root 14 Jun 02:39 cert.pem
.r-xr-xr-x  701 root 14 Jun 02:39 cgroups-down
.r-xr-xr-x 3.5k root 14 Jun 02:39 cgroups-up
.rwxr--r-- 3.2k root 14 Jun 02:32 config.ovpn
.r-xr-xr-x 3.1k root 14 Jun 02:39 dns-leak-protect
.r-xr-xr-x  678 root 14 Jun 02:39 install-update
.rwxr--r-- 4.1k root 14 Jun 02:41 rules.v4
.rwxr--r--  399 root 14 Jun 02:41 rules.v6
.r-xr-xr-x 2.1k root 14 Jun 02:39 update-network-manager
.r-xr-xr-x 2.3k root 14 Jun 02:39 update-resolv-conf
.r-xr-xr-x  14k root 14 Jun 02:39 update-systemd-resolved
drwxr-xr-x    - root 14 Jun 02:39 windscribe_nameservers
```
Manually putting these into /etc/windscribe gives a working setup. Not sure how you would handle something like that in the package itself though.
