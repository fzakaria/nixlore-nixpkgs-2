From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Fri, 27 May 2022 15:03:07 +0000
Message-ID: <174950.c1139703069@nixpkgs.nixlore.dev>
In-Reply-To: <174950@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#issuecomment-1139703069
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I'm not sure how to write such a function. I've been thinking for a while that we have `overrideAttrs`, `override` but why not `wrap`, as a method of all packages? The only way I've ever seen to make a wrapper has been `runCommand "foo" {buildInputs = [makeWrapper];} "wrapProgram foo --set PATH ..."`, which I'm getting tired of typing, as it also makes code less readable. Are there other ways of making a wrapper, than `makeWrapper` + `runCommand` right now in Nix?
