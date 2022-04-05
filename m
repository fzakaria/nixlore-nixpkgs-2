From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Tue, 05 Apr 2022 09:52:57 +0000
Message-ID: <166451.c1088500263@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1088500263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope we don't use the bundled one, but the commit (or some around it) might contain other necessary changes for newer zlib in Qt.  Darwin defaults to Qt 5.12 even on _newest nixpkgs_... so perhaps that would better get addressed some time, too.
