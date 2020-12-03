From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Thu, 03 Dec 2020 08:32:12 +0000
Message-ID: <100653.c737749061@nixpkgs.nixlore.dev>
In-Reply-To: <100653@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#issuecomment-737749061
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trepetti, the problem with having two channels for me is that now i cannot check for upgraded packages in the stable channel with
```console
$ nix-env -u --dry-run
```
-- it shows everything from the unstable too.
