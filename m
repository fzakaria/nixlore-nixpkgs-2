From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Fri, 28 Jan 2022 08:27:09 +0000
Message-ID: <156974.c1023990236@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1023990236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really sorry for the regression.

Precise rebuild amounts pulled from ofborg-eval (quite high):
```
  27940 aarch64-linux
  28698 i686-linux
      4 x86_64-darwin
  31411 x86_64-linux
```
