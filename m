From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Mon, 18 Oct 2021 13:19:43 +0000
Message-ID: <141288.rc730913629@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc730271416@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc730271416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r730913629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -930,33 +921,4 @@ Note that this will fetch the latest overlay version when rebuilding your system
>  
>  ### Rust overlay usage {#rust-overlay-usage}
>  
> -The overlay contains attribute sets corresponding to different versions of the rust toolchain, such as:

Thank you for reviewing @happysalada !

> It would be a bit duplicating the information. The intent is just to make it easier to consume.
I understand you might disagree here, I don't feel strongly about this.

I do see what you are saying. This manual section should be a one stop shop for how to get something done in Rust using nix or on NixOS.

So I'll restore those sections for the practical examples you raise.
