From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Mon, 03 Nov 2025 18:15:01 +0000
Message-ID: <195117.c3481876462@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-3481876462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround, it’s possible to instruct Git to rewrite SSH clone URLs to HTTPS.

In https://github.com/NixOS/nixpkgs/pull/458145 I use `preFetch` to set those environment variables.
