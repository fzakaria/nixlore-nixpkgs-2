From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 19:51:17 +0000
Message-ID: <135527.c904928411@nixpkgs.nixlore.dev>
In-Reply-To: <135527@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#issuecomment-904928411
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR can go straight into master.

test.trim_dir fails on darwin for me, so you can go ahead and add it to the ctest excludes for now. I'll investigate and see whether it's an upstream issue or something on our end.
