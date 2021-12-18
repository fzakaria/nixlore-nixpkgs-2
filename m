From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Sat, 18 Dec 2021 22:59:46 +0000
Message-ID: <150591.c997296703@nixpkgs.nixlore.dev>
In-Reply-To: <150591@nixpkgs.nixlore.dev>
References: <150591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150591#issuecomment-997296703
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New branch, based on update in https://github.com/NixOS/nixpkgs/pull/138386:

* Rebased onto fresh `release-21.05` (2949ed36539dcc6cd08e95b25d42e19ffab3d027)
* Replace deb-based source archive with rpm-based source archive.  This is needed because this update is not published as deb-based archive.
* Update to newest version 8.1.13.1, which hopefully fixes the log4j vulnerability in the `tsm-client` package: [IBM Security Bulletin](https://www.ibm.com/support/pages/node/6527080)

I tested the command line interface with a real TSM-server, without any problems.
