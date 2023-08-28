From: "joconcepts" <joconcepts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis: Missing systemd units
Date: Mon, 28 Aug 2023 06:52:31 +0000
Message-ID: <251903.c1695131127@nixpkgs.nixlore.dev>
In-Reply-To: <251903@nixpkgs.nixlore.dev>
References: <251903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251903#issuecomment-1695131127
X-GitHub-Login: joconcepts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main issue is that meson does not recognize systemd during build:
```
Program /nix/store/sv913a9r7r6s21q9wwb1jd6panl86bnm-clevis-19/lib/systemd/systemd-reply-password /nix/store/sv913a9r7r6s21q9wwb1jd6panl86bnm-clevis-19/lib/systemd/systemd-reply-password /usr/lib/systemd/systemd-reply-password /usr/lib/systemd/systemd-reply-password found: NO
```
