From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.B4dM4n.vscode-nixpkgs-fmt: fix
Date: Sat, 05 Jun 2021 04:04:56 +0000
Message-ID: <125021.c855179374@nixpkgs.nixlore.dev>
In-Reply-To: <125021@nixpkgs.nixlore.dev>
References: <125021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125021#issuecomment-855179374
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested locally and it works. I will squash the commits.
Here is what I have tested, that without the nixpkgs-fmt available system wide, this still works.
The idea being, I don't want to have a hidden dependency to the nixpkgs-fmt system wide. With this the extension will have access to it.

Also I thought the extension should be all in smallcase since that is also how vscode stores it. I will make the name change from B4dM4n to b4dm4n.

After I make the changes I will leave this open over the weekend in case somebody wants to comment.

For me this was the first test of making a dependency available for a package. There are a couple more I want to have like this, like elixir-ls for example.
