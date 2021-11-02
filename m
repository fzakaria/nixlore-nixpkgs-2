From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Tue, 02 Nov 2021 00:22:45 +0000
Message-ID: <141288.rc740640167@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc730271416@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc730271416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r740640167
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

it is looking good.
I would if possible include a section on how to use that overlay (not only in the shell but also in a derivation. As you know it's not just a matter of adding it to the build inputs.
I am using crate2nix so perhaps it's not worth adding here, but under crate2nix, there is a `buildRustCrate` function where you have to override the `rustc` attribute with the correct version. I've never done it with `buildRustPackage` but I'm sure there is a similar trick. Mentioning that might save time to some people.
The PR looks good though, happy to merge if you are stretched for time (or if you don't think that's really necessary).
