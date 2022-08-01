From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Two small cleanups
Date: Mon, 01 Aug 2022 14:48:19 +0000
Message-ID: <183967.c1201304015@nixpkgs.nixlore.dev>
In-Reply-To: <183967@nixpkgs.nixlore.dev>
References: <183967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183967#issuecomment-1201304015
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OT: Would be nice to use common-path to define a better stdenvNoCC called commonEnv perhaps?

If you mean it would be better to build `stdenv` from `stdenvNoCC` by adding the C compiler than the reverse like today where we remove it, then yes I agree.
