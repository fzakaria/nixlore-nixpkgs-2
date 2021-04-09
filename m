From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 16:01:26 +0000
Message-ID: <118661.c816784965@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816784965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - I have a hard time with the distinction between `master`, `staging`, `staging-next` and equivalent stable branches.  What goes where?  [...]

I thought `staging*` was [documented](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-staging-branch), but the freeze-RFC (0085) will unfortunately complicate the rules.  And I guess it could be more explicit about what's a "mass-rebuild" and mention the ofborg labels.
