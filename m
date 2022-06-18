From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Sat, 18 Jun 2022 14:40:46 +0000
Message-ID: <177962.c1159476387@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1159476387
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking [lsp-mode's code](https://github.com/emacs-lsp/lsp-mode/blob/master/clients/lsp-csharp.el#L132-L139) it seems it expects to the server to be present on a path that was installed if you installed directly via lsp-mode with `lsp-install-server` which is not good, there is a way to use a specific server path though, via the `lsp-csharp-server-path` variable
