From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sloccount: fix locale warnings when running with non-default locale
Date: Sat, 20 Jun 2020 08:53:36 +0000
Message-ID: <89891.c646965003@nixpkgs.nixlore.dev>
In-Reply-To: <89891@nixpkgs.nixlore.dev>
References: <89891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89891#issuecomment-646965003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds worth looking into why the default isn't enough.
> LOCALE_ARCHIVE /run/current-system/sw/lib/locale/locale-archive

The full archive is over 200MB, which is why we don't use it by default.
