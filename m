From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: correct license field
Date: Sun, 17 Jan 2021 10:12:10 +0000
Message-ID: <109596.c761765684@nixpkgs.nixlore.dev>
In-Reply-To: <109596@nixpkgs.nixlore.dev>
References: <109596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109596#issuecomment-761765684
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there license file seems to be lgpl21Only https://github.com/alsa-project/alsa-lib/blob/master/COPYING

`COPYING` contains the original content of the license (LGPLv2.1). Paragraph 13 of the license describes the usage of  "any later version". Upstream is clarifying it in their file headers that later versions of the LGPLv2.1 are supported. Thus from my point of view LGPLv2.1+ is correct.

Is in sync with other distributions:

- Fedora: https://src.fedoraproject.org/rpms/alsa-lib/blob/master/f/alsa-lib.spec#_13
- Debian: https://metadata.ftp-master.debian.org/changelogs//main/a/alsa-lib/alsa-lib_1.2.4-1.1_copyright
