From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.octref.vetur: init at 0.34.1
Date: Tue, 08 Jun 2021 20:59:02 +0000
Message-ID: <126128.c857140271@nixpkgs.nixlore.dev>
In-Reply-To: <126128@nixpkgs.nixlore.dev>
References: <126128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126128#issuecomment-857140271
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Took some time to figure out how to install the package from my locally cloned repo, but I've got it running locally here now. I've been testing with the [Veturpack ](https://github.com/octref/veturpack) example repo and it seems like everything works out of the box as expected (without installing VLS through NixOS or npm). It seems like VLS is already a dependency of the plugin itself through its own package.json.

Do we still need to override this behavior by pulling in VLS as a dependency to this? Would love to hear your thoughts and if indeed we need to do that, a few more pointers would be nice :)
