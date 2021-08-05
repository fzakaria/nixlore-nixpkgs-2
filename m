From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: remove default sourceExecutableName
Date: Thu, 05 Aug 2021 22:06:22 +0000
Message-ID: <132788.c893838127@nixpkgs.nixlore.dev>
In-Reply-To: <132788@nixpkgs.nixlore.dev>
References: <132788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132788#issuecomment-893838127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe `sourceExecutableName` was added recently though I'm not sure about it's purpose, if it's just `code` -> `code-insiders` you can just use `executableName`.

the sourceExecutableName is the name of the executable in the vscode source which is `code` for vscode and `code-insiders` for vscode insiders

since sourceExecutableName is being set in the expression it does not use executableName https://github.com/NixOS/nixpkgs/blob/439b1605227b8adb1357b55ce8529d541abbe9eb/pkgs/applications/editors/vscode/generic.nix#L15
