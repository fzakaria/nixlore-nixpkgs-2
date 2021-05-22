From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Sat, 22 May 2021 17:46:18 +0000
Message-ID: <123720.c846441759@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#issuecomment-846441759
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp It's good to be nit-picky, nixos-rebuild is arguably the most important NixOS command, so we should get things right.

I can't reply to the review above for some reason, so I'll just do it here:
I tested remote building while only passing `--build-host` without `--target-host`, the created `./result` link is valid, as the build is copied back to the local machine when completed.
Is there something I am missing?
