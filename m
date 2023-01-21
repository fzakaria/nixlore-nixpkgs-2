From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Sat, 21 Jan 2023 16:06:25 +0000
Message-ID: <191229.c1399279579@nixpkgs.nixlore.dev>
In-Reply-To: <191229@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#issuecomment-1399279579
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to quote these names is not a great inconvenience. It’s an intended feature of the Nix language, and I think we should use it more often. These attribute paths are based on the unique identifiers used for the extensions in the Visual Studio Marketplace, and using anything different risks confusing users. The fact that autocomplete does not work for them is an issue with `nix repl` that ought to be fixed and not a reason to contort the language.
