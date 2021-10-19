From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:33:04 +0000
Message-ID: <124556.rc731933833@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731920893@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731920893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731933833
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -774,7 +774,7 @@ The standard environment provides a number of useful functions.
> 
>  ### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
> 
> -Constructs a wrapper for a program with various possible arguments. For example:
> +A setup-hook that can be added to a derivation's inputs. It adds a `makeWrapper` bash function that constructs a wrapper for a program with various possible arguments. For example:

That is important to specify. It could be a separate sentence, so you don't need to conflate the two concepts, command / setup hook.
