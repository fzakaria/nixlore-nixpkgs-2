From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 10:33:22 +0000
Message-ID: <219354.c1454693271@nixpkgs.nixlore.dev>
In-Reply-To: <219354@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#issuecomment-1454693271
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was possible to significantly reduce the size of the image while maintaining the necessary functionality:
```
l /boot | grep rescue
-r--r--r--  1 root root 392M Jan  1  1970 rescue-initrd
-r--r--r--  1 root root 7.5M Jan  1  1970 rescue-kernel
```
