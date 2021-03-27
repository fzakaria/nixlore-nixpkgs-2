From: "loops" <loops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator profiling tools missing `perfparser`
Date: Sat, 27 Mar 2021 20:04:18 +0000
Message-ID: <107585.c808794942@nixpkgs.nixlore.dev>
In-Reply-To: <107585@nixpkgs.nixlore.dev>
References: <107585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107585#issuecomment-808794942
X-GitHub-Login: loops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, on a different distro I had this same problem which was resolved by installing elfutils-devel and then recompiling qt-creator.  The build silently skips building this tool if this dependency is absent.
