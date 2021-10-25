From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Mon, 25 Oct 2021 00:12:13 +0000
Message-ID: <126557.c950424017@nixpkgs.nixlore.dev>
In-Reply-To: <126557@nixpkgs.nixlore.dev>
References: <126557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126557#issuecomment-950424017
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for unsandboxed builds so would be nice to have before 21.11 branchoff. It is basically inconceivable that this will cause failures given that it doesn't change the content-addressed hash. So I'm going to giddyup and merge this if no one requests changes.
