From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Mon, 02 Oct 2023 07:35:15 +0000
Message-ID: <257473.c1742531445@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1742531445
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -   Is there a reason for `let babashka-unwrapped = buildGraalvmNativeImage {...} in babashka-unwrapped` instead of just `buildGraalvmNativeImage {...}`?

I think you answered the question yourself in the next item:

> -   You use babashka itself in the update script

i.e. the reason is so that I can do that :slightly_smiling_face:  Or is there a nicer way?

As for rewriting the whole script in babashka: I'll give it a shot once this PR has landed. Was a deep enough rabbit hole as it is already and I'm sure that this would be an even deeper dig :smile:
