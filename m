From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically updating lxqt fails
Date: Tue, 15 Dec 2020 22:15:56 +0000
Message-ID: <106935.c745602160@nixpkgs.nixlore.dev>
In-Reply-To: <106935@nixpkgs.nixlore.dev>
References: <106935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106935#issuecomment-745602160
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be with the attributes `lxqt.preRequisitePackages`, `lxqt.corePackages` and `lxqt.optionalPackages`, which are defined as lists of packages. If they are commented out the update command works.

cc @jtojnar for comment.
