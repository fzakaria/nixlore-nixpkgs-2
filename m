From: "Marco-Sulla" <Marco-Sulla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sat, 15 Jan 2022 20:14:35 +0000
Message-ID: <146765.c1013747438@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-1013747438
X-GitHub-Login: Marco-Sulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May you re-test with the latest version? I completely refactored the C code. My CI/CD gives me no segfaults now, with more than 600 tests positive on MacOS, Linux and Windows.
