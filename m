From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 31 Dec 2020 19:52:44 +0000
Message-ID: <108063.rc550681618@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550681618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
> @@ -0,0 +1,31 @@
> +# Languages and frameworks {#chap-language-support}
> +
> +The standard build environment makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accomodated by overriding the appropriate phases of `stdenv`. However, there are specialised functions in Nixpkgs to easily build packages for other programming languages, such as Perl or Haskell. These are described in this chapter.
> +
> +* [Agda](agda.html)

Hardest part are the anchors. You will want something independent of output format and decoupled from file structure. That way you can render it to anything, including a single-page HTML. This is where document-oriented tools like Docbook with document-wide identifiers shine and tools that are file-based have to resort to ugly hacks.
