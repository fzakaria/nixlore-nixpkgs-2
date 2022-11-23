From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Wed, 23 Nov 2022 15:42:21 +0000
Message-ID: <201844.c1325277607@nixpkgs.nixlore.dev>
In-Reply-To: <201844@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#issuecomment-1325277607
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps hooks are the wrong tool for the job here.

I think hooks are an ok tool, but `runCommand` is not. You could use `mkDerivation` instead, with `dontUnpack = true;` to get phases and hooks.
