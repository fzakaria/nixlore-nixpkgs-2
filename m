From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Fri, 30 Apr 2021 20:36:57 +0000
Message-ID: <120832.c830368363@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-830368363
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: I got a `/format` command to work based on https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/rebase.yml 

Shown here:
* [In action](https://github.com/Synthetica9/nixpkgs-format-testbed/pull/13)
* [Action code](https://github.com/Synthetica9/nixpkgs-format-testbed/blob/master/.github/workflows/format_comment.yml)

This uses `git filter-branch`, which is full of footguns, so this should definitely be checked thoroughly!  However, this is a relatively simple use, so it _should_ be okay. Very interested in feedback on this.
