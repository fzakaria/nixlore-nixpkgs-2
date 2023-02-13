From: "rvnstn" <rvnstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enc: init at 1.1.0
Date: Mon, 13 Feb 2023 11:07:46 +0000
Message-ID: <215708.rc1104317778@nixpkgs.nixlore.dev>
In-Reply-To: <215708.rc1103173342@nixpkgs.nixlore.dev>
References: <215708@nixpkgs.nixlore.dev> <215708.rc1103173342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215708#discussion_r1104317778
X-GitHub-Login: rvnstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enc/default.nix b/pkgs/tools/security/enc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      Enc is a CLI tool for encryption, a modern and friendly alternative to GnuPG.
> +      It is easy to use, secure by default and can encrypt and decrypt files using password or encryption keys,
> +      manage and download keys, and sign data.
> +      Our goal was to make encryption available to all engineers without the need to learn a lot of new words, concepts,
> +      and commands. It is the most beginner-friendly CLI tool for encryption, and keeping it that way is our top priority.
> +    '';
> +    license = licenses.mit;
> +  };

Yes, thanks, fixed.
