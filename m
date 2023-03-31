From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mailutils
Date: Fri, 31 Mar 2023 22:56:55 +0000
Message-ID: <223967.c1492697039@nixpkgs.nixlore.dev>
In-Reply-To: <223967@nixpkgs.nixlore.dev>
References: <223967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223967#issuecomment-1492697039
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4e300e071b97e1e3a6ba4d856cc65e5386366f6f is the first bad commit. It makes sense that password checks in the test suite stop working after this change.
