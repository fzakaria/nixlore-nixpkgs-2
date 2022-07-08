From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 08 Jul 2022 03:39:05 +0000
Message-ID: <179530.r1032367006@nixpkgs.nixlore.dev>
In-Reply-To: <179530@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#pullrequestreview-1032367006
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@linsui: Debugger does not work here. Tried with both file debugging and pytest test debug to no avail. There most likely is something wrong with the extension packaging.

My env is:

`nix-shell -I nixpkgs=. -p 'vscode-with-extensions.override{ vscodeExtensions = with vscode-extensions; [  ms-python.python ms-python.vscode-pylance ]; }'
`

I tried with a very simple project (at https://github.com/jraygauthier/jrg-poetry-nix-experiment ).
