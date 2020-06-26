From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes immediately after startup
Date: Fri, 26 Jun 2020 19:53:27 +0000
Message-ID: <91349.c650369045@nixpkgs.nixlore.dev>
In-Reply-To: <91349@nixpkgs.nixlore.dev>
References: <91349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91349#issuecomment-650369045
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give more data I have a similar setup but I do not have any issues running Steam even when this NFS server is offline.

```
example.net:/mnt/data /mnt/nas nfs soft,noauto,noatime,nodiratime,x-systemd.automount,x-systemd.mount-timeout=10,timeo=14,users 0 0
```
