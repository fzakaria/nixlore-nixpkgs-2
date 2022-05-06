From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Fri, 06 May 2022 09:12:14 +0000
Message-ID: <171054.c1119413722@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-1119413722
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note: You can set [`programs.command-not-found.enable`](https://search.nixos.org/options?channel=unstable&show=programs.command-not-found.enable&from=0&size=50&sort=relevance&type=packages&query=command-not-found) to `false` to suppress the error messages until this is fixed.

Maybe we should disable it by default in Flakes until someone implements Flakes support on `command-not-found`?

Sadly, the only way that I know to check if we are evaluating in Flakes mode is error-prone (checking if `builtins.currentSystem` attr exist).
