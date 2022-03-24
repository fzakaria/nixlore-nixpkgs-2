From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM builds broken for x86_64-darwin on unstable
Date: Thu, 24 Mar 2022 20:33:29 +0000
Message-ID: <165670.c1078217342@nixpkgs.nixlore.dev>
In-Reply-To: <165670@nixpkgs.nixlore.dev>
References: <165670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165670#issuecomment-1078217342
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoPatchElfHook` shouldn't run in Darwin anyway, so if the commit is you said is an issue this should be a easy fix (disable it on Darwin).
