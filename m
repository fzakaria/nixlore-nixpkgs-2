From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 11 Mar 2022 10:57:37 +0000
Message-ID: <104457.c1065003103@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1065003103
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, turns out upstream's patch for t/lei-sigpipe.t was not fixing the problem, could you please rerun the tests, you should have a more verbose trace now.
- [X] Add a patch to unignore SIGPIPE instead of unblocking it.
- [X] Enable `TEST_LEI_ERR_LOUD`.
