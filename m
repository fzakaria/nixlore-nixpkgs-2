From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ruby,neovim}: fix build with content-addressed derivations
Date: Tue, 03 Oct 2023 03:13:09 +0000
Message-ID: <258705.c1744096838@nixpkgs.nixlore.dev>
In-Reply-To: <258705@nixpkgs.nixlore.dev>
References: <258705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258705#issuecomment-1744096838
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt https://github.com/NixOS/nixpkgs/pull/211783, I think this should be a separate parameter for `mkDerivation` instead of overriding the meaning of `(dis)allowed{References,Requisites}` by discarding the context (breaking content-addressed derivations along the way).
