From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages: revert removal of `scandir` and `typing`
Date: Tue, 13 Dec 2022 05:26:38 +0000
Message-ID: <205808.c1347768918@nixpkgs.nixlore.dev>
In-Reply-To: <205808@nixpkgs.nixlore.dev>
References: <205808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205808#issuecomment-1347768918
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reverting `typing` too @fabianhjr, both `python2Packages.pathlib2` and `gimp.override { withPython = true; }` build fine now (b1ecd69a5b403a3a93d2919e2d15bbc23e3347fc).
