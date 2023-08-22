From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.fixedHashes: init
Date: Tue, 22 Aug 2023 10:27:08 +0000
Message-ID: <248746.c1687922151@nixpkgs.nixlore.dev>
In-Reply-To: <248746@nixpkgs.nixlore.dev>
References: <248746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248746#issuecomment-1687922151
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further motivation, for the record: the test must be moved also because the fixed hashes should be enforced on `texlive` as packaged in Nixpkgs. Overriding `texlive` outside of Nixpkgs should not require additional fixed hashes which is a side effect of the current `assert`.
