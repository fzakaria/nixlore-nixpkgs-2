From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: add vscode-with-extensions compatibility
Date: Sat, 17 Jun 2023 21:14:55 +0000
Message-ID: <192889.c1595862544@nixpkgs.nixlore.dev>
In-Reply-To: <192889@nixpkgs.nixlore.dev>
References: <192889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192889#issuecomment-1595862544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.mkPackageOptionMD` does not seem to support `lib.literalExpression`.
Its fine in our case however, as the multi-line string is indented which in markdown denotes a code block. I removed `lib.literalExpression` and it looks just fine
