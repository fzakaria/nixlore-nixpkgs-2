From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 14 Sep 2021 10:19:17 +0000
Message-ID: <137601.c919017168@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-919017168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not as easy, because that C file seems applied multiple times with different file names passed in `DATABASE` define.  You can't compare strings in preprocessor.  Well overall I'm quite afraid of maintenance nightmare on glibc updates if we keep such patches.
