From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sun, 27 Feb 2022 08:08:52 +0000
Message-ID: <161935.c1053335193@nixpkgs.nixlore.dev>
In-Reply-To: <161935@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#issuecomment-1053335193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like more changes are needed according to `fwupd.tests`:

> AssertionError: fwupd package contains the following paths in /etc that are not listed in passthru.filesInstalledToEtc: {'fwupd/msr.conf'}
