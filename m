From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Wed, 09 Mar 2022 19:49:36 +0000
Message-ID: <162243.c1063298014@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1063298014
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, this is why it conflicts: https://gitlab.com/qemu-project/qemu/-/commit/67a71e3b71a2834d028031a92e76eb9444e423c6

`9p-darwin` patch set moves the deleted code to a new location, so the patch will need to take that into account if it's still needed on Linux. I don't know enough about what it's doing to assess whether it's still important, though, but if so, I'm happy to modify the file for this PR.
