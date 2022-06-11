From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware workstation / player font issue (square characters instead of text)
Date: Sat, 11 Jun 2022 12:17:09 +0000
Message-ID: <177270.c1152914065@nixpkgs.nixlore.dev>
In-Reply-To: <177270@nixpkgs.nixlore.dev>
References: <177270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177270#issuecomment-1152914065
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found reason for missing fonts, it just loads _fonts.conf_ from _lib/vmware/libconf/etc/fonts/fonts.conf_  instead of system path and vmware's config points to wrong FHS paths, removing file fixes it, i will make a PR with fix, thanks.
