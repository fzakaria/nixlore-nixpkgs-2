From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.octref.vetur: init at 0.34.1
Date: Wed, 09 Jun 2021 02:42:57 +0000
Message-ID: <126128.c857327562@nixpkgs.nixlore.dev>
In-Reply-To: <126128@nixpkgs.nixlore.dev>
References: <126128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126128#issuecomment-857327562
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing this!

After having a look, it seems that vetur doesn't rely on an external vls. Usually when plugins rely on an external dependency they specify a command to call the dependency inside the 'contributes' part of the package.json.
Since this extension is not relying on an external dependency, I think it's good to merge.

Thanks again for your contribution!
