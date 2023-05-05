From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvi: init at 7.3.22
Date: Fri, 05 May 2023 10:52:12 +0000
Message-ID: <230014.c1536076442@nixpkgs.nixlore.dev>
In-Reply-To: <230014@nixpkgs.nixlore.dev>
References: <230014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230014#issuecomment-1536076442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The result does contain a few manpages, but sadly when I tried to add `outputs = [ "out" "man" ];` it gave me `pop_var_context: head of shell_variables not a function context` . So I gave up on it.

Have you tried [installManPage](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/installShellFiles.section.md)?
