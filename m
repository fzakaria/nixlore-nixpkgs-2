From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Tue, 13 Jun 2023 23:29:13 +0000
Message-ID: <237557.rc1228802635@nixpkgs.nixlore.dev>
In-Reply-To: <237557.rc1228794266@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.rc1228794266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1228802635
X-GitHub-Login: pennae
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

possibly! would wait for feedback from users on that. we don't know of any users outside of nixpkgs, and if no users complain about this changing for 23.11 then maybe we can remove it 24.05. if we follow the same process as introducing markdown support we'd have to wait until 24.11 to remove this.

> On a more general note, is there a fixed format we can use to explicitly mark TODOs for specific releases?

don't know of any, and without a real process in place that wouldn't make too much sense anyway. deprecations are extremely ad-hoc, and usually not in a good way.
