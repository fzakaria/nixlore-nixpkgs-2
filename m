From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift fails to build: 'linux/cyclades.h' file not found
Date: Fri, 22 Oct 2021 01:26:31 +0000
Message-ID: <142531.c949168958@nixpkgs.nixlore.dev>
In-Reply-To: <142531@nixpkgs.nixlore.dev>
References: <142531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142531#issuecomment-949168958
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like swift is using a bundled llvm source tree, so we will have to apply the patch from https://github.com/NixOS/nixpkgs/commit/199b7c505b0390429b08edf68552e8a6ff4a08ce
