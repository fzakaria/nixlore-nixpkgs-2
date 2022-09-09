From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 19:43:26 +0000
Message-ID: <189318.c1242392597@nixpkgs.nixlore.dev>
In-Reply-To: <189318@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1242392597
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replaced `renderFromMD : bool` with `renderer : enum [ "docbook+md" "markdown" ]`
- using docbook with `renderer = "markdown"` is now treated as a hard error (which will become necessary in the future *anyway*)
- documentation updated to match
