From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Wed, 05 Apr 2023 07:26:15 +0000
Message-ID: <222826.c1497042606@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#issuecomment-1497042606
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the `Merge branch ...` commits. They are just confusing, and rebasing should always be preferred instead of merging.
To do so you can `git rebase --interactive HEAD~5` and follow the instructions in that text file. For the merge commits, you can just prepend `drop`.
