From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not build on darwin-x86_64 - undefined symbols
Date: Mon, 23 May 2022 23:35:08 +0000
Message-ID: <168984.c1135240442@nixpkgs.nixlore.dev>
In-Reply-To: <168984@nixpkgs.nixlore.dev>
References: <168984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168984#issuecomment-1135240442
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an open issue about updating the SDK: #101229

You can try the above comment for changing the Go version back to 1.17.

An alternative is using a prebuilt version of golangci-lint. For example: https://github.com/sagikazarmark/go-bin-flake

(Note: it's not a very nice solution, but works for the moment)
