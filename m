From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 22:54:04 +0000
Message-ID: <98143.c694542615@nixpkgs.nixlore.dev>
In-Reply-To: <98143@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#issuecomment-694542615
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last two failures are a result of the first failure with the `-6` return code. Which apparently means the `word2vec` sub process aborted. Could be a memory allocation issue, but I'm not too sure.
