From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Tue, 11 Jul 2023 13:33:27 +0000
Message-ID: <241870.c1630844727@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1630844727
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn, unfortunately that does not seem to be the case for me. Checking `locale(1)` on macOS 13.4.1 does not mention `LC_PAPER` and searching the Internet for it reveals that it seems to be a glibc extension as stated in [`locale(5)`](https://man7.org/linux/man-pages/man5/locale.5.html) on Linux:

```
In addition, since glibc 2.2, the GNU C library supports the
following nonstandard categories:

       •  LC_ADDRESS
       •  LC_IDENTIFICATION
       •  LC_MEASUREMENT
       •  LC_NAME
       •  LC_PAPER
       •  LC_TELEPHONE
```

Do you have any reference about `LC_PAPER` ~~reference~~ being available on macOS by any chance?
