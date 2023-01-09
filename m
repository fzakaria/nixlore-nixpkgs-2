From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Mon, 09 Jan 2023 18:05:58 +0000
Message-ID: <209753.c1376038470@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1376038470
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also requires a method to locate the `ld.so.cache` file for the script:
```
   ldconfig -f /etc/ld-nix.so.conf -C /etc/.../ld.so.cache
```
