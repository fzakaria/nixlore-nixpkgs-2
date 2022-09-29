From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 10:04:53 +0000
Message-ID: <193493.c1262058090@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1262058090
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can we move patchShebangs instead as I suggested in https://github.com/NixOS/nixpkgs/pull/193458#issuecomment-1261806749?

Assuming `dontPatch = true`, wouldn’t that potentially cause unexpected side effects (e.g. *patching* some codegen scripts in GOROOT), especially since Go builds just fine without patches?
