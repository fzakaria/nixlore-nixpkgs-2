From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 19 Nov 2020 00:16:24 +0000
Message-ID: <102306.c730038989@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-730038989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash How are darwin-stubs supposed to work when I need to add new frameworks. The source file here https://github.com/NixOS/nixpkgs/commit/3456ef6f300d3882890d09f1fd91d39baaf986c4?w=1#diff-c4d8bbc3261c329aad6d37bf66765868a01dcf4b838d8622d16959d8597ebed8R111 does not exist and I am not sure if I handled this correct with my change.

Also this python package does not work correctly with tbd I think and requires the line removed here https://github.com/NixOS/nixpkgs/commit/3456ef6f300d3882890d09f1fd91d39baaf986c4?w=1#diff-c4d8bbc3261c329aad6d37bf66765868a01dcf4b838d8622d16959d8597ebed8L97. Any advice How to fix that correct?
