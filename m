From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Thu, 26 Jan 2023 23:16:52 +0000
Message-ID: <212032.c1405800932@nixpkgs.nixlore.dev>
In-Reply-To: <212032@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#issuecomment-1405800932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the module needs updating or fwupd will crash:

```
Jan 26 23:12:44 theo fwupd[142266]: 22:12:44.245 FuEngine             migrating OverrideESPMountPoint=/boot to EspLocation
Jan 26 23:12:44 theo fwupd[142266]: Failed to load daemon: failed to load engine: Failed to create file ?/etc/fwupd/daemon.conf.6HZBZ1?: Read-only file system
```

**Edit:** Opened https://github.com/NixOS/nixpkgs/pull/212860
