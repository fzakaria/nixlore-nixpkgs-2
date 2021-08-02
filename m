From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 06:17:48 +0000
Message-ID: <132309.rc680681221@nixpkgs.nixlore.dev>
In-Reply-To: <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r680681221
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    sha256 = "1qgia6vqb6fhyfj8w925xl6k6zidrp2gj5f32bpi94lwwhi6p9pd";
> +  };
> +
> +  fseqSrc = fetchFromGitHub {
> +    owner = "darbyjohnston";
> +    repo = "fseq";
> +
> +    # DJV just pulls in the tip of the fseq master branch.

I did not understand this comment.

Do DJV uses vendoring or something like?
