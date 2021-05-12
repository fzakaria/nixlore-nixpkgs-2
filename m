From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 12 May 2021 05:44:04 +0000
Message-ID: <117451.c839464730@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-839464730
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 If I don't see `stdenv.cc.cc` being referenced in an expression, and see `dontBuild = true`, is it safe to rewrite it to `stdenvNoCC.mkDerivation`? What other things should I check?
