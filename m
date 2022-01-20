From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Thu, 20 Jan 2022 16:52:38 +0000
Message-ID: <130847.c1017709912@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-1017709912
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… ok I had completely forgotten about this PR, sorry about it! So I've rebased to latest master, removed all the miscellaneous package bumps that already made it in, and removed pyrsistent which is apparently no longer needed indeed. Given the feedback on the PR I'll land as is, and we can then iterate to eg. reduce the closure size, though I'd maybe lean more towards all-features-by-default unless someone gets motivated enough to add nixos-specific error messages to explain how to make things work again :)
