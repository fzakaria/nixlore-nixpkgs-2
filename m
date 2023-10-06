From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Fri, 06 Oct 2023 10:25:37 +0000
Message-ID: <257473.c1750364652@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1750364652
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre

> Regarding the `let babashka-unwrapped = buildGraalvmNativeImage {...}`, I don't see a better way. I'd like to update `buildGraalvmNativeImage` to mimic the behavior of `mkDerivation`, so we could do something like `buildGraalvmNativeImage (finalAttrs: ...)`, and remove the `let` binding and the `rec`, but that's something for the future. I'm adding it to my TODO list, but no promises.

Cool, sounds good! OK then, let's keep it as it is for now.

> Regarding rewriting the script in babashaka, I agree, better to do it on another PR.

:+1:

> I want to mention that I have plans to work on some helpers to make easier to integrate babashka in nix derivations. Something similar to [https://github.com/DeterminateSystems/nuenv](https://github.com/DeterminateSystems/nuenv) but with babashka, I'd like to write complex derivations with Nix + Babahska, without any bash. Probably I'll start with it on [https://github.com/jlesquembre/clj-nix](https://github.com/jlesquembre/clj-nix), but if it's successful, I'd like to upstream it to nixpkgs.

That would be excellent. Ping me when you have something to try out, then I can give the conversion of the babashka package a go and hopefully provide you with some feedback :slightly_smiling_face:
