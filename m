From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix build on darwin
Date: Fri, 23 Oct 2020 05:04:38 +0000
Message-ID: <101441.c714913618@nixpkgs.nixlore.dev>
In-Reply-To: <101441@nixpkgs.nixlore.dev>
References: <101441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101441#issuecomment-714913618
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I still have the same issue with this. Fails at `something wrong with LDFLAGS=""` but works when using `-Wl,-w`.
