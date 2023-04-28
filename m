From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: fix runtime.text
Date: Fri, 28 Apr 2023 19:22:05 +0000
Message-ID: <228731.c1527992978@nixpkgs.nixlore.dev>
In-Reply-To: <228731@nixpkgs.nixlore.dev>
References: <228731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228731#issuecomment-1527992978
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody else stumbles across the same problem as me: The solution is to write the changes in `after/ftplugin/markdown.vim`, not `ftplugin/markdown.vim`. This PR works.
