From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Fri, 12 Feb 2021 02:14:15 +0000
Message-ID: <107933.c777923384@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-777923384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, I meant to say `nixpkgs-review` not `nixpkgs-update`, which the update bot. Sorry.

you can do `nixpkgs-review pr 107933 --package ruby_3_0` to just build ruby, similarly, if you can use similar cli tools like `hub pr checkout 107933` and it will just fetch and checkout the branch.  You will probably have to apply @manveru 's patch to get some progress.
