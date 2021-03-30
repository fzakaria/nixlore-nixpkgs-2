From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Tue, 30 Mar 2021 02:30:05 +0000
Message-ID: <117895.c809857920@nixpkgs.nixlore.dev>
In-Reply-To: <117895@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#issuecomment-809857920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it going to enforce vertical whitespace? I use nixfmt, but it preserves vertical whitespace.

I don't know. The only real difference I noticed it's that nixfmt enforces short lines for very long strings which usually ends up with a strange line break after the variable followed by a 140 character URL which does not improve anything.
