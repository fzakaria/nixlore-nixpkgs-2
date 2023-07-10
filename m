From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Mon, 10 Jul 2023 00:32:34 +0000
Message-ID: <153335.c1627882270@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1627882270
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there. I have spent a long while trying to understand why this issue is happening and based on @NicolasGuilloux's solution, I came up with my own and I have written a blogpost for people who are newer to NixOS to also walk them through how to get this working on their machines!

I basically rewrote the patch to be as small as possible so it's less likely to break in the future and I modified the overlay so you can add a list of IDE's you want to use as servers instead of just one.

You can find the details here: https://blog.tymscar.com/posts/jetbrainsremotedevservernixos/
