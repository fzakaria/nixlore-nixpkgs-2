From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Fri, 07 May 2021 22:44:57 +0000
Message-ID: <115011.r654906588@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#pullrequestreview-654906588
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got it building with these changes. It doesn't work as expected, but it's closer to what we need (hopefully).
For example, running `kcr-fzf` gives:
```
/home/mihai/.nix-profile/bin/kcr-fzf: line 3: kcr-fzf-: command not found
```
and `kcr-fzf-buffers` complains it can't find `fzf`.
