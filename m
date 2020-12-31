From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 31 Dec 2020 23:07:30 +0000
Message-ID: <108063.rc550703904@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc550681618@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc550681618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550703904
X-GitHub-Login: ryantm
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

I have a new anchor system now. There is a anchors.nix where you associate an anchor with a file. Right now it only supports HTML but I'll update that to be more generic.
