From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use rcodesign verification on Xcode
Date: Mon, 29 Apr 2024 14:13:22 +0000
Message-ID: <254330.c2082868252@nixpkgs.nixlore.dev>
In-Reply-To: <254330@nixpkgs.nixlore.dev>
References: <254330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254330#issuecomment-2082868252
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I thought #254330 (comment) was in the todo list, sorry.

It was more of a "should we optimistically build these tools" doubt, but I guess that's independent of this PR per-se as it also applies to the pre-existing steps. I'm thinking one solution would be adding one last step along the lines of "you can run these commands inside `nix-shell -p blabla`"

> LGTM, just need to adhere to the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

Should be better now. Also rebased
