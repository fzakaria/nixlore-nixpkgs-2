From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCE NixOS images can't be listed
Date: Wed, 05 May 2021 15:42:00 +0000
Message-ID: <121789.c832795587@nixpkgs.nixlore.dev>
In-Reply-To: <121789@nixpkgs.nixlore.dev>
References: <121789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121789#issuecomment-832795587
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 for context, there are 3 places where images are stored:
> 
> * `gs://nixos-images` (mostly old ones)
> * `gs://nixos-cloud-images` (apparently now deprecated)
> * `nixos-cloud` (no bucket here)
> 
> Seems like the switch `nixos-images` -> `nixos-cloud-images` happened in [b894dd8](https://github.com/NixOS/nixpkgs/commit/b894dd8b821d74b25911f63762c24024107d9372) (3 years ago).

Makes sense, but someone uploaded a 20.03 release, that's the one I am using for quite some time (since I found in nixos.wiki).

```
 397747554  2020-05-03T02:36:23Z  gs://nixos-images/google-cloud-nixos-20.03.1639.73e73c7d6b5.raw.tar.gz
 256556736  2014-12-17T10:51:00Z  gs://nixos-images/nixos-14.10pre-git-x86_64-linux.raw.tar.gz
 291081495  2015-01-16T16:36:46Z  gs://nixos-images/nixos-14.12.323.91643074-x86_64-linux.raw.tar.gz
 290985235  2014-12-19T12:45:58Z  gs://nixos-images/nixos-14.12.542.4c9ef9f7-x86_64-linux.raw.tar.gz
TOTAL: 4 objects, 1236371020 bytes (1.15 GiB)
```
