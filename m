From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 0.9.1 -> 0.7.9
Date: Thu, 02 Feb 2023 20:00:05 +0000
Message-ID: <207070.c1414293585@nixpkgs.nixlore.dev>
In-Reply-To: <207070@nixpkgs.nixlore.dev>
References: <207070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207070#issuecomment-1414293585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For this reason, Thinc/spaCy (the only users of this package in nixpkgs) have reverted to 0.7.x until this issue is resolved.

This does not fix `python310Packages.spacy` according to ofborg and a `nixpkgs-review` in the comments. I think additional patching or downgrades need to be done to prove the point.
