From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 11:49:54 +0000
Message-ID: <193493.c1262166228@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1262166228
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having thought about this some more I don't think `bash make.bash` should be merged anyway, it is a workaround for a problem that has only been created by using `dontPatch = true;`.
