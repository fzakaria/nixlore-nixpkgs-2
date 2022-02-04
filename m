From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zsh-fzf~tab` from Nixpkgs can crash shell
Date: Fri, 04 Feb 2022 16:12:12 +0000
Message-ID: <158120.c1030132213@nixpkgs.nixlore.dev>
In-Reply-To: <158120@nixpkgs.nixlore.dev>
References: <158120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158120#issuecomment-1030132213
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been confirmed. It is caused by the compiled `fzftab.so`.  I need some time to  debug.

Temporarily, you can run `zmodload -u aloxaf/fzftab` after loading fzf-tab(nixpkgs version)
