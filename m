From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 21:25:26 +0000
Message-ID: <257473.c1738099264@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1738099264
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre OK got back to it earlier than expected :smile: Check it out! 

Note that `updateScript` was broken since the introduction of the wrapper: it still invoked `update-source-version babashka` but it should now have invoked `update-source-version babashka-unwrapped` instead! Fixed while I was in there anyway.

Hope the changes make sense and be sure to squash before merge (not sure if GH automatically squashes fixup commits?)
