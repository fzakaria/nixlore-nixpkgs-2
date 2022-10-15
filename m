From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: fix build on darwin
Date: Sat, 15 Oct 2022 15:23:58 +0000
Message-ID: <195707.c1279766277@nixpkgs.nixlore.dev>
In-Reply-To: <195707@nixpkgs.nixlore.dev>
References: <195707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195707#issuecomment-1279766277
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs a bit more explanation (both here and in the code).

This is only for the `checkPhase`? Does the `checkPhase` explicitly invoke `gcc`? If so, why is it not better to find those references and substitute them?
