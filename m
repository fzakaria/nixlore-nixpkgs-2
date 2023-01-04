From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-assume-role: init at 0.3.2
Date: Wed, 04 Jan 2023 08:53:36 +0000
Message-ID: <208952.c1370635071@nixpkgs.nixlore.dev>
In-Reply-To: <208952@nixpkgs.nixlore.dev>
References: <208952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208952#issuecomment-1370635071
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding yourself to maintainer list should be separate commit.

> 7.1.8. maintainers
> A list of the maintainers of this Nix expression. Maintainers are defined in nixpkgs/maintainers/maintainer-list.nix. 
> There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit
> titled “maintainers: add alice”, and reference maintainers with maintainers = with lib.maintainers; [ alice bob ].

https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers

Other than that -- it builds for me. Didn't check if it actually works.

Also, please consider installing README.md, optionally converting it to html. This tool does not have man page and its `--help` is very terse.
