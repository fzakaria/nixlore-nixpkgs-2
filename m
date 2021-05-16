From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 17:33:32 +0000
Message-ID: <123258.c841849274@nixpkgs.nixlore.dev>
In-Reply-To: <123258@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#issuecomment-841849274
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a warning on my system after applying these changes:
```
May 16 18:27:37 myserv systemd[1]: acme-example.com.service:48: Failed to parse system call, ignoring: ~@ipc
May 16 18:27:37 myserv systemd[1]: acme-example.com.service:48: Failed to parse system call, ignoring: ~@keyring
May 16 18:27:37 myserv systemd[1]: acme-example.com.service:48: Failed to parse system call, ignoring: ~@resources
May 16 18:27:37 myserv systemd[1]: acme-example.com.service:48: Failed to parse system call, ignoring: ~@setuid
```
Is the syntax correct? I don't know what it should be personally.
