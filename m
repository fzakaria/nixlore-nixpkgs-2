From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2021.9 -> 1.2021.12
Date: Thu, 14 Oct 2021 09:21:35 +0000
Message-ID: <141615.c943175385@nixpkgs.nixlore.dev>
In-Reply-To: <141615@nixpkgs.nixlore.dev>
References: <141615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141615#issuecomment-943175385
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM ! Thanks for making it :)

In case your ever want to update it again yourself, I used:
`nix run nixpkgs#nix-update -- --format --build --commit plantuml --version=1.2021.12`
So just replace the version there, most times specifying `--version` isn't needed.
