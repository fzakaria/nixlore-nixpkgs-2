From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 18:32:05 +0000
Message-ID: <132309.rc681185741@nixpkgs.nixlore.dev>
In-Reply-To: <132309.rc680817892@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.rc680817892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r681185741
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +  fseqSrc = fetchFromGitHub {
> +    owner = "darbyjohnston";
> +    repo = "fseq";
> +
> +    # DJV just pulls in the tip of the fseq master branch.
> +    rev = "545fac6018100f7fca474b8ee4f1efa7cbf6bf45";
> +
> +    sha256 = "0qfhbrzji05hh5kwgd1wvq2lbf81ylbi7v7aqk28aws27f8d2hk0";

Applied.
