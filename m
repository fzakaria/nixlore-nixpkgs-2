From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only first Python subtest failure is reported by nix-build
Date: Mon, 29 Nov 2021 15:08:08 +0000
Message-ID: <147558.c981722970@nixpkgs.nixlore.dev>
In-Reply-To: <147558@nixpkgs.nixlore.dev>
References: <147558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147558#issuecomment-981722970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving everything to `assert` means giving up on self-contained subtests. There's still value in making tests self-contained, even if we don't make the test driver rely on that. If the test cases look like independent ones, that's a stimulus for at least some test authors to write better tests.
It seems that these considerations need to be documented.
