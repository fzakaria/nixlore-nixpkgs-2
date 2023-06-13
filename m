From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Tue, 13 Jun 2023 23:14:11 +0000
Message-ID: <237557.rc1228794266@nixpkgs.nixlore.dev>
In-Reply-To: <237557.patch.f52f531a4e47@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.patch.f52f531a4e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1228794266
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -39,12 +39,17 @@
>  # allow docbook option docs if `true`. only markdown documentation is allowed when set to
>  # `false`, and a different renderer may be used with different bugs and performance
>  # characteristics but (hopefully) indistinguishable output.
> -, allowDocBook ? true
> +# deprecated since 23.11.
> +# TODO remove in a while.

Would it be reasonable to set this to be removed before the next major release (24.05)? On a more general note, is there a fixed format we can use to explicitly mark TODOs for specific releases?
