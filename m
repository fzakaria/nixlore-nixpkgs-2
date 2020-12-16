From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 21:37:22 +0000
Message-ID: <106845.rc544640701@nixpkgs.nixlore.dev>
In-Reply-To: <106845.patch.59f9db8b090c@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.patch.59f9db8b090c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544640701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -0,0 +1,52 @@
> +# Trivial builders {#chap-trivial-builders}
> +
> +Nixpkgs provides a couple of functions that help with building derivations. The most important one, `stdenv.mkDerivation`, has already been documented above. The following functions wrap `stdenv.mkDerivation`, making it easier to use in certain cases.
> +
> +## `runCommand`{#trivial-builder-runCommand}

Not sure but I would expect a space between the heading text and attributes to be necessary, if not just for consistency.
