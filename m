From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: old/new swapped in `nix-build --check`?
Date: Fri, 26 Jun 2020 13:05:40 +0000
Message-ID: <91531.c650168169@nixpkgs.nixlore.dev>
In-Reply-To: <91531@nixpkgs.nixlore.dev>
References: <91531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91531#issuecomment-650168169
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I confused myself here.

I thought the `interpreter directive changed` was part of some `--check` diffing logic, but it's just the normal thing `patchShebangs` does.
