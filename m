From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make codesign_allocate available in PATH on aarch64-darwin
Date: Mon, 13 Mar 2023 11:09:17 +0000
Message-ID: <220966.c1465940683@nixpkgs.nixlore.dev>
In-Reply-To: <220966@nixpkgs.nixlore.dev>
References: <220966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220966#issuecomment-1465940683
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although it feels like this should me solved somewhere else

Agreed, but I have pointed out this problem in 2021 in the context of `pkgs.writers` especially and nothing has happened since then. Furthermore, the “obvious” solution of using an absolute path in `post-link-sign-hook` causes illegal references during aarch64-darwin bootstrapping — that is something I have resolved not to debug, as I only have the stake in aarch64-darwin that I want to be left alone by it…
