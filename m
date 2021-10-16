From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Sat, 16 Oct 2021 14:37:23 +0000
Message-ID: <141288.rc730271416@nixpkgs.nixlore.dev>
In-Reply-To: <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r730271416
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -930,33 +921,4 @@ Note that this will fetch the latest overlay version when rebuilding your system
>  
>  ### Rust overlay usage {#rust-overlay-usage}
>  
> -The overlay contains attribute sets corresponding to different versions of the rust toolchain, such as:

I feel two things are actually useful here.
- how to select a version and it's toolchain.
- How to do an override to actually use the right rust version in compilation.

It would be a bit duplicating the information. The intent is just to make it easier to consume.
I understand you might disagree here, I don't feel strongly about this.
