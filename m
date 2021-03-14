From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 16:02:48 +0000
Message-ID: <116283.rc593922318@nixpkgs.nixlore.dev>
In-Reply-To: <116283.rc593880849@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.rc593880849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593922318
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/m2r/default.nix b/pkgs/tools/text/m2r/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-JNLPEXMoiISh4RnKP+Afj9/PJp9Lrx9UYHsfuGAL7uI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    docutils
> +  ];
> +
> +  buildInputs = [

Isn't it the reverse? Things needed only while building are in `nativeBuildInputs` while those needed in run are in`buildInputs`.
