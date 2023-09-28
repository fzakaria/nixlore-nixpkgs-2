From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 11:39:16 +0000
Message-ID: <256884.c1738979886@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1738979886
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that fmt compiles fine if I specify `-DFMT_HEADER_ONLY` - but linking the `fmt` library causes problems.
Step by step... maybe we'll actually get there. (in a followup PR though)
