From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 22:19:17 +0000
Message-ID: <99968.c721403790@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721403790
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm really not very qualified to comment on this :)

Well, it's still nice to get feedback, in case you're going down the wrong path. Thanks for your input.

The FHS "regressions" are more around creating kernel namespaces, which makes it feel like you're developing on "someone else's machine" rather than your own.

I think I will use the `vscode.fhs` path for now, and then when we are "stable enough" maybe switch it.
