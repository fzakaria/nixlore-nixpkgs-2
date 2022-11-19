From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Don't error out on changes files warning
Date: Sat, 19 Nov 2022 20:49:46 +0000
Message-ID: <201912.c1320966440@nixpkgs.nixlore.dev>
In-Reply-To: <201912@nixpkgs.nixlore.dev>
References: <201912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201912#issuecomment-1320966440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could keep this but hide it behind an option that's automatically set to true in the NixOS module.
But then why not have the option be something like `exitcodeZeroOnWarning` and not only apply to changed files? See https://github.com/NixOS/nixpkgs/pull/201969.
