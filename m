From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Sat, 13 Mar 2021 13:37:34 +0000
Message-ID: <115012.c798392152@nixpkgs.nixlore.dev>
In-Reply-To: <115012@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#issuecomment-798392152
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so anyone up for a merge? That CVE isn't pretty. I've been running this patched version via my overlay since the CVE was published and everything seems to work just fine
```
$ ssh-keyscan ::1
# ::1:22 SSH-2.0-OpenSSH_8.5
# ::1:22 SSH-2.0-OpenSSH_8.5
```
