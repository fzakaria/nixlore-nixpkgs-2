From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 12 Jul 2023 10:30:06 +0000
Message-ID: <243032.c1632253628@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#issuecomment-1632253628
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> cmakeFlags = [
>   "-DBASH_COMPLETION_COMPLETIONSDIR=${placeholder "out"}/share/bash-completions/completions"
> ];
> ```

Cannot work due to `FIND_PACKAGE(bash-completion)` will redefine `BASH_COMPLETION_COMPLETIONSDIR`.
