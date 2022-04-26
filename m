From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: patch client path used in smb share
Date: Tue, 26 Apr 2022 05:03:37 +0000
Message-ID: <92378.c1109347326@nixpkgs.nixlore.dev>
In-Reply-To: <92378@nixpkgs.nixlore.dev>
References: <92378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378#issuecomment-1109347326
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before PR:
```
nix path-info -Sh ./result
/nix/store/4il7r8fgh26brziawhcw0knj1h4ww1lc-zfs-user-2.1.4       278.6M
```
After PR:
```
nix path-info -Sh ./result
/nix/store/yw1by07874clir1jqlnvc9xz7k27q3vh-zfs-user-2.1.4       358.6M
```
