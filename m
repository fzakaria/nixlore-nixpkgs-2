From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: get source from looking-glass.io
Date: Fri, 29 Sep 2023 17:56:59 +0000
Message-ID: <174984.c1741286920@nixpkgs.nixlore.dev>
In-Reply-To: <174984@nixpkgs.nixlore.dev>
References: <174984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174984#issuecomment-1741286920
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the intent of this PR. Generally I'd prefer `fetchFromGitHub` over `fetchurl` as it's easier to point to other branches, apply patches etc.

The PR comment is:

> Ensures that the version that's output is what the devs expect to make support easier.

... but AFAICS in the old situation the version/tag of the source was used as the VERSION, and the VERSION found in the tar.gz. from looking-glass.io is also that version?

(aside from this, this PR also has various merge conflicts)
