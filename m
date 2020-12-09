From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tldextract: add missing dependency
Date: Wed, 09 Dec 2020 21:13:49 +0000
Message-ID: <106420.c742060248@nixpkgs.nixlore.dev>
In-Reply-To: <106420@nixpkgs.nixlore.dev>
References: <106420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106420#issuecomment-742060248
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add doCheck = false; and pythonImportsCheck.

Done 👍 

> Lexicon fails 

Looks like this is an issue with the lexicon derivation itself, which i think can be fixed in a seperate PR.
