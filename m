From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: re-add mention of mdDoc marker
Date: Mon, 14 Nov 2022 14:37:27 +0000
Message-ID: <201187.rc1021621038@nixpkgs.nixlore.dev>
In-Reply-To: <201187.patch.07e5701aca54@nixpkgs.nixlore.dev>
References: <201187@nixpkgs.nixlore.dev> <201187.patch.07e5701aca54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201187#discussion_r1021621038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -59,8 +59,9 @@ The function `mkOption` accepts the following arguments.
>  :   A textual description of the option, in [Nixpkgs-flavored Markdown](
>      https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format, that will be
>      included in the NixOS manual. During the migration process from DocBook
> -    to CommonMark the description may also be written in DocBook, but this is
> -    discouraged.
> +    it is necessary to mark descriptions written in CommonMark with `lib.mdDoc`.

Would be also nice to add it to the code sample above.
