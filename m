From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Tue, 10 Nov 2020 22:23:06 +0000
Message-ID: <98166.c725003448@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-725003448
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carletes, modules from `extraPython3Packages` ends up available to `nvim-python3`. Try to make sure it's the one you invoke (e.g., as `nvim-python3 -m jedi`).
