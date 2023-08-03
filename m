From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 03 Aug 2023 14:35:22 +0000
Message-ID: <246975.c1664106249@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1664106249
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
checking for guile... /nix/store/p17pq5mpkv6sg330i0rjxp8fw0w8zscx-guile-3.0.9/bin/guile
checking for Guile version >= 3.0... 3.0.9
checking for guild... /nix/store/p17pq5mpkv6sg330i0rjxp8fw0w8zscx-guile-3.0.9/bin/guild
checking for guile-config... /nix/store/p17pq5mpkv6sg330i0rjxp8fw0w8zscx-guile-3.0.9/bin/guile-config
checking for guile-3.0 >= 3.0.3... yes
checking for guile-3.0... yes
checking if (gnutls) is available... yes
checking if (git) is available... no
configure: error: Guile-Git is missing; please install it.
```

Currently stuck at build not picking up `guile-git` for some reason.

https://paste.debian.net/hidden/7caac4c1/
