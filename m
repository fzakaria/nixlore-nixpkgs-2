From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Mon, 24 Apr 2023 04:28:15 +0000
Message-ID: <226061.rc1174765245@nixpkgs.nixlore.dev>
In-Reply-To: <226061.rc1170311416@nixpkgs.nixlore.dev>
References: <226061@nixpkgs.nixlore.dev> <226061.rc1170311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061#discussion_r1174765245
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -1,6 +1,6 @@
>  { pkgs ? (import ./.. { }), nixpkgs ? { }}:
>  let
> -  doc-support = import ./doc-support { inherit pkgs nixpkgs; };
> +  doc-support = import ./doc-support { inherit pkgs; nixpkgs-revision = nixpkgs.revision; };

No, it doesn't.

I guess there's some ambiguity about what are valid entry points into nixpkgs.  Maybe this should wait until that question gets answered.
