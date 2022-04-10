From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jesec-libtorrent failing test
Date: Sun, 10 Apr 2022 15:41:35 +0000
Message-ID: <167854.c1094299428@nixpkgs.nixlore.dev>
In-Reply-To: <167854@nixpkgs.nixlore.dev>
References: <167854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167854#issuecomment-1094299428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps triggered by upgrading glibc from 2.33 to 2.34?  (some change in getaddrinfo() behavior)
