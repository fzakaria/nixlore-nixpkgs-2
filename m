From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: replace glibcLocales through all the system
Date: Fri, 25 Mar 2022 07:49:09 +0000
Message-ID: <164826.c1078747286@nixpkgs.nixlore.dev>
In-Reply-To: <164826@nixpkgs.nixlore.dev>
References: <164826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164826#issuecomment-1078747286
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normal way is to keep no runtime reference to locale archive and allow supplying one through `$LOCALE_ARCHIVE` variable.  If a package is doing it differently, they probably have some reason why they don't want it overridden.
