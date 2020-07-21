From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Tue, 21 Jul 2020 20:07:14 +0000
Message-ID: <93327.c662079505@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-662079505
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way it's easier e.g. to fix serious (security) problems in the packages, including all their dependencies.  Also, packages don't live in isolation &ndash; one NixPkgs commit is a set of packages that should work _together_ well (for example, the build farm runs VM tests on full systems).  A different combination (of historic versions) might work well or it might not, especially for packages that are more tightly coupled to each other.
