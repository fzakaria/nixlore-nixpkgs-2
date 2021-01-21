From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perldevel: 5.33.5 -> 5.33.6, perl-cross: b444794 -> 4c55233
Date: Thu, 21 Jan 2021 19:10:34 +0000
Message-ID: <110321.c764872293@nixpkgs.nixlore.dev>
In-Reply-To: <110321@nixpkgs.nixlore.dev>
References: <110321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110321#issuecomment-764872293
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
[..]
> Please check the offending substituteInPlace for typos or changes in source.

Hi, I don't think this is a good idea: Changing the `substituteInPlace` in the `postInstall` will trigger a mass rebuild as it would affect `perl532`, and `perl530`, not only `perldevel`. Also, this is out of scope for this PR.
