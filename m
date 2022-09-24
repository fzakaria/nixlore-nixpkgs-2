From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: resolve locale-setting error
Date: Sat, 24 Sep 2022 02:20:17 +0000
Message-ID: <185123.c1256836426@nixpkgs.nixlore.dev>
In-Reply-To: <185123@nixpkgs.nixlore.dev>
References: <185123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185123#issuecomment-1256836426
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nix on Ubuntu. Runing mysql-shell without `LOCALE_ARCHIVE` set, I get the following warning:
```
Cannot set LC_ALL to locale en_US.UTF-8: No such file or directory
```
