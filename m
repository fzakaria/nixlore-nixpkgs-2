From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Mon, 20 Dec 2021 16:42:07 +0000
Message-ID: <145634.c998093248@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-998093248
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thall This doesn't solve the problem. Because now `yarn` will not work with any project that's using an older version 

https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-973978780

The reason why the shebang should stay the same is this, `yarn` will work as expected in any project & picking up the project version correctly.
